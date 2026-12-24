(defsystem "sql-query-sqlite3"
  :version "0.2.1"
  :description "sql-query dialect backend — SQLite3"
  :author "Nikolai Matiushev"
  :license "MIT"
  :depends-on ("sql-query" (:version "json-protocol" "0.3.0"))
  :properties (:cl-repo (:ci (:with ("sql-backend-sqlite3"))))
  :serial t
  :pathname "src"
  :components ((:file "package")
               (:file "extensions")
               (:file "dialect")
               (:file "vendor"))
  :in-order-to ((test-op (test-op "sql-query-sqlite3/tests"))))

(defsystem "sql-query-sqlite3/tests"
  :depends-on ("sql-query-sqlite3"
               "sql-backend-sqlite3"
               "json-backend-jzon"
               (:version "rove" "0.15.1")
               (:version "rove-fixtures" "0.1.2"))
  :pathname "tests"
  :serial t
  :components ((:file "package")
               (:file "helpers")
               (:file "sqlite3-test"))
  :perform (test-op (o c)
             (unless (symbol-call :rove :run c)
               (error "tests failed for ~A" (component-name c)))))
