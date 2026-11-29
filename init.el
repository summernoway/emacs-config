;; -*- lexical-binding: t; -*-
(setq make-backup-files nil)
(setq auto-save-default nil)

(org-babel-load-file
 (expand-file-name
  "config.org"
  user-emacs-directory))
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(custom-safe-themes
   '("5d38628d532ba2ad045f2a0d27920997c50385e579d37d9d6d91982556ad58db"
     "bff893acaaa433e1a1e6692eac668c1aa7fedd5ac35d9f51a9f630c48a60d9aa"
     default)))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
