# Feed recipe texts directly into emacs
set script-interpreter := [
	"emacs",
	"--quick",
	"--batch",
	"-L", ".",
	"-l", "aoc-2026",
	"-l"
]

[script]
test:
	(message "emacs %s" emacs-version)
	(ert-run-tests-batch-and-exit)
