# Pure-Janet JetBrains-style language intelligence for org.

(def- org-keywords ["TODO" "DONE" "#+TITLE:" "#+AUTHOR:" "#+BEGIN_SRC" "#+END_SRC" "#+RESULTS:" "SCHEDULED:" "DEADLINE:"])
(def- org-stdlib ["#+BEGIN_SRC janet" "#+END_SRC" "#+PROPERTY:"])
(def- org-symbol-rules [["* " "module"] ["** " "module"] ["*** " "module"]])
(def- org-import-prefixes [])

(lang-intel/define "org"
  {:keywords org-keywords
    :completions (janet-intel/context-completions "org" org-stdlib)
    :formatter (fn [text &] (janet-format/clean text {:indent 2}))
    :analyze (fn [buf path text]
               (janet-intel/analyze-text "org" buf path text org-symbol-rules org-import-prefixes))
    :hover (janet-intel/hover-with-ast "org")
    :inspections [(janet-intel/todo-inspection "org")
                  (janet-intel/trailing-ws-inspection "org")]
    :intentions [(janet-intel/flip-eq-intention "org")
                 (janet-intel/doc-comment-intention "org" "#")]})
