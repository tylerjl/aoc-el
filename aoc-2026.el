;;; -*- lexical-binding: t; -*-
(require 'dash)
(require 'ert)
(require 'quelpa)
(require 's)

(defun 2026-1-solve (compare input)
  (->> input
       (s-trim)
       (s-lines)
       (-frequencies)
       (-sort (lambda (a b) (funcall compare (cdr a) (cdr b))))
       (-take 3)
       (--map (-> it (car) (cl-parse-integer)))
       (apply #'*)))

(defun 2026-1-1 (input)
  (2026-1-solve #'> input))

(defun 2026-1-2 (input)
  (2026-1-solve #'< input))

(ert-deftest 2026-1 ()
  (let ((sample (quelpa-slurp-file "./resources/test/2026/1.txt")))
    (should (= (2026-1-1 sample) 186276))
    (should (= (2026-1-2 sample) 193050))))

(provide 'aoc-2026)
