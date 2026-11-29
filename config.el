;; -*- lexical-binding: t; -*-
(defvar bootstrap-version)
(let ((bootstrap-file
       (expand-file-name
        "straight/repos/straight.el/bootstrap.el"
        (or (bound-and-true-p straight-base-dir)
            user-emacs-directory)))
      (bootstrap-version 7))
  (unless (file-exists-p bootstrap-file)
    (with-current-buffer
        (url-retrieve-synchronously
         "https://raw.githubusercontent.com/radian-software/straight.el/develop/install.el"
         'silent 'inhibit-cookies)
      (goto-char (point-max))
      (eval-print-last-sexp)))
  (load bootstrap-file nil 'nomessage))

(setq package-enable-at-startup nil)
(straight-use-package 'use-package)

(use-package evil :straight t
  :init
  (evil-mode))
(use-package evil-collection :straight t
  :after evil
  (evil-collection-init))
(use-package evil-tutor :straight t)

;; disables bars
(menu-bar-mode -1)
(tool-bar-mode -1)
(scroll-bar-mode -1)

;; line numbers
(global-display-line-numbers-mode 1)
(global-visual-line-mode t)
(setq display-line-numbers-type 'relative)

;; indent lines
(use-package indent-guide :straight t)
(indent-guide-global-mode)

;; install and load gruvbox
(use-package gruvbox-theme :straight t)
(load-theme 'gruvbox-dark-medium t)

;; sets default and variable fonts to jbm nerd
(set-face-attribute 'default nil
  :font "JetBrainsMono Nerd Font"
  :height 120
  :weight 'medium)
(set-face-attribute 'variable-pitch nil
  :font "JetBrainsMono Nerd Font"
  :height 120
  :weight 'medium)
(set-face-attribute 'fixed-pitch nil
  :font "JetBrainsMono Nerd Font"
  :height 120
  :weight 'medium)

;; locks comments to italic
(set-face-attribute 'font-lock-comment-face nil
  :slant 'italic)
(set-face-attribute 'font-lock-keyword-face nil
  :slant 'italic)

;; fixes stuff with emacs clients
(add-to-list 'default-frame-alist '(font. "JetBrainsMono Nerd Font-12"))

(use-package which-key :straight t
    :init
      (which-key-mode 1)
    :config
      (setq which-key-side-window 'bottom
  	  which-key-sort-order #'which-key-key-order-alpha
  	  which-key-sort-uppercase-first nil
  	  which-key-add-column-padding 1
  	  which-key-max-display-columns nil
  	  which-key-min-display-lines 6
  	  which-key-side-window-slot -10
  	  which-key-side-window-max-heigh 0.25
  	  which-key-idle-delay 0.8
  	  which-key-max-description-length 25
  	  which-key-allow-imprecise-window-firt t
  	  which-key-separator " > " ))

  (use-package general :straight t
    :config
    (general-evil-setup)
  ;; set up 'SPC' as the global leader key
  (general-create-definer spc/leader-keys
    :states '(normal insert visual emacs)
    :keymaps 'override
    :prefix "SPC" ;; set leader
    :global-prefix "M-SPC") ;; access leader in insert mode

  (spc/leader-keys
    "b" '(:ignore t :wk "buffer")
    "bb" '(switch-to-buffer :wk "Switch buffer")
    "bk" '(kill-this-buffer :wk "Kill this buffer")
    "bn" '(next-buffer :wk "Next buffer")
    "bp" '(previous-buffer :wk "Previous buffer")
    "br" '(revert-buffer :wk "Reload buffer")

    "c" '(:ignore t :wk "open stuff")
    "cc" '(summer/open-config :wk "Open Config File")
    "cd" '(dired-jump :wk "Open Dired in current dir")
    "cl" '(summer/open-last-file :wk "Last opened file")
    "cp" '(summer/open-projects :wk "Open Projects folder")
    "cr" '(counsel-recentf :wk "Find recent files") 

    "w" '(:ignore t :wk "window manipulation")
    "ww" '(evil-window-delete :wk "close this window") 
    ;; splits
    "wn" '(evil-window-new :wk "new window")
    "ws" '(evil-window-split :wk "horizontal split window")
    "wv" '(evil-window-vsplit :wk "vertical split window")
    ;; motions
    "wh" '(evil-window-left :wk "window left")
    "wj" '(evil-window-down :wk "window down")
    "wk" '(evil-window-up :wk "window up")
    "wl" '(evil-window-right :wk "window right")
    ;; move windows
    "w H" '(buf-move-left :wk "Buffer move left")
    "w J" '(buf-move-down :wk "Buffer move down")
    "w K" '(buf-move-up :wk "Buffer move up")
    "w L" '(buf-move-right :wk "Buffer move right")  
  
    "tt" '(summer/spawn-shell :wk "opens a shell")

    "rr" '(summer/reload-config :wk "reload emacs config")
    ))

;; not general, but a custom bind for zooming in and out
  (global-set-key (kbd "C-=") 'text-scale-increase)
  (global-set-key (kbd "C--") 'text-scale-decrease)
  (global-set-key (kbd "<C-wheel-up>") 'text-scale-increase)
  (global-set-key (kbd "<C-wheel-down>") 'text-scale-decrease)

;; opens my config file in 1 command
(defun summer/open-config ()
  "Open Summer's Org config file."
  (interactive)
(find-file "~/.emacs.d/config.org"))

;; opens projects folder in dired
(defun summer/open-projects ()
  "Opens Projects folder in dired."
  (interactive)
(dired "~/Projects"))

;; opens the last used file not already open
(recentf-mode 1)
(defun summer/open-last-file ()
"Visit the most recently opened file that isn't already in a buffer."
(interactive)
(let ((open-files (mapcar 'buffer-file-name (buffer-list)))
      last-file)
  (catch 'found
    (dolist (file recentf-list)
      (unless (member file open-files)
        (setq last-file file)
        (throw 'found t))))
  (if last-file
      (find-file last-file)
    (message "No recent file to open"))))

;; opens a shell /bin/bash
(defun summer/spawn-shell ()
  "Opens a shell in current dir."
  (interactive)
(term "/bin/bash"))

;; reloads emacs config
(defun summer/reload-config ()
  (interactive)
  (load-file user-init-file)
  (load-file user-init-file))

(use-package ebuild-mode
 :straight t)

(use-package nix-mode
  :straight t
  :mode "\\.nix\\'")

(use-package toc-org :straight t
  :commands toc-org-enable
  :init (add-hook 'org-mode-hook 'toc-org-enable))

(add-hook 'org-mode-hook 'org-indent-mode)
  (use-package org-bullets :straight t)
  (add-hook 'org-mode-hook (lambda () (org-bullets-mode 1))) 

(electric-indent-mode -1)

(use-package counsel :straight t
  :after ivy
  :config (counsel-mode))

(use-package ivy
  :bind
  ;; ivy-resume resumes the last Ivy-based completion.
  (("C-c C-r" . ivy-resume)
   ("C-x B" . ivy-switch-buffer-other-window))
  :custom
  (setq ivy-use-virtual-buffers t)
  (setq ivy-count-format "(%d/%d) ")
  (setq enable-recursive-minibuffers t)
  :config
  (ivy-mode))

(use-package all-the-icons-ivy-rich :straight t
  :ensure t
  :init (all-the-icons-ivy-rich-mode 1))

(use-package ivy-rich :straight t
  :after ivy
  :ensure t
  :init (ivy-rich-mode 1) ;; this gets us descriptions in M-x.
  :custom
  (ivy-virtual-abbreviate 'full
   ivy-rich-switch-buffer-align-virtual-buffer t
   ivy-rich-path-style 'abbrev)
  :config
  (ivy-set-display-transformer 'ivy-switch-buffer
                               'ivy-rich-switch-buffer-transformer))
