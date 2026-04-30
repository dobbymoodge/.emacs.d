;;; i-mode-config.el --- mode configs -*- lexical-binding: t; -*-

;;; Commentary:

;; Configs for modes and hooks.

;;; Code:

;; set up modes
;; major modes
(add-to-list 'auto-mode-alist '("\\.qml\\'" . javascript-mode))
(add-to-list 'auto-mode-alist '("\\.jsx\\'" . javascript-mode))
(setq-default indent-tabs-mode nil
              major-mode 'text-mode)

;; elpy
(elpy-enable)

;; helm

(require 'helm)
(helm-mode 1)
;; (when (executable-find "curl")
;;   (setq helm-google-suggest-use-curl-p t))

(setq helm-split-window-in-side-p t
      helm-move-to-line-cycle-in-source t
      helm-ff-file-name-history-use-recentf t
      helm-buffers-fuzzy-matching t
      helm-recentf-fuzzy-matching t
      helm-M-x-fuzzy-match t)

;; coffee-mode
(setq coffee-tab-width 2)

;; make directories on save
(add-hook 'before-save-hook
          (lambda ()
            (when buffer-file-name
              (let ((dir (file-name-directory buffer-file-name)))
                (when (and (not (file-exists-p dir))
                           (y-or-n-p (format "Directory %s does not exist. Create it?" dir)))
                  (make-directory dir t))))))

;; web-mode
;; SAMER: Lazy load web-mode?
(setq web-mode-markup-indent-offset 2)
(setq web-mode-css-indent-offset 2)
(setq web-mode-code-indent-offset 2)

;; fill
;;(setq fill-column 80)
;; The original value is "\f\\|[ \t]*$", so we add the bullets (-), (+), and (*).
;; There is no need for "^" as the regexp is matched at the beginning of line.
;; TODO: get this to work for comments.
;;(setq paragraph-start "\f\\|[ \t]*$\\|[ \t]*[-+*] ")

;; tasklist


;; TODO: enable this & make it global.
;; (use-hard-newlines 1 'never)

;; shell-mode
;; TODO: ask emacs-devel about this.
(add-to-list 'display-buffer-alist '(".*shell.*" . ((display-buffer-same-window) . nil)))

;; whitespace
(setq-default indicate-empty-lines t)
(set-face-attribute 'trailing-whitespace nil
                      :foreground 'unspecified
                      :inverse-video 'unspecified
                      :slant 'unspecified
                      :weight 'unspecified
                      :background "grey")

;; god-mode
;; (require 'god-mode)
;; (defun my-update-cursor ()
;;   (setq cursor-type (if (or god-local-mode buffer-read-only)
;;                         'box
;;                       'bar)))

;; (add-hook 'god-mode-enabled-hook 'my-update-cursor)
;; (add-hook 'god-mode-disabled-hook 'my-update-cursor)

;; eshell
;; (add-to-list 'god-exempt-major-modes 'eshell-mode)
(setq eshell-cmpl-cycle-completions nil)

;; erc
(setq erc-track-enable-keybindings nil)
(add-hook 'erc-insert-post-hook 'erc-save-buffer-in-logs)
(setq erc-save-buffer-on-part t)

;; overwrite-mode
(fmakunbound 'overwrite-mode)

;; scroll
(setq scroll-preserve-screen-position t)

;; git-gutter
(global-git-gutter-mode +1)

;; projectile-mode
(projectile-global-mode)
(defun projectile-symbol-at-point () "") ;; turn off this anti-feature.
(setq projectile-find-dir-includes-top-level t)
(setq projectile-switch-project-action (lambda () (dired (projectile-project-root))))

;; turn off bell
(setq visible-bell nil)
(setq ring-bell-function 'ignore)

;; sourcegraph-mode
;;(require 'sourcegraph nil 'noerror)

;; guide-key
;; (setq guide-key/guide-key-sequence '("C-c p" "C-x r"))
;; (guide-key-mode 1)
;; (setq guide-key/recursive-key-sequence-flag t)

;; popwin-mode
(require 'popwin)
(popwin-mode 1)

;; save-place
(require 'saveplace)
(setq-default save-place t)

;; ido-mode, flx-ido
;; (require 'flx-ido)
;; ;; By default, ido does not have flex matching enabled.
;; (setq ido-enable-flex-matching t
;;       ido-everywhere t
;;       ;; By default, ido-mode will change your directory if you type
;;       ;; the name of a file that doesn't exist. Set
;;       ;; ido-auto-merge-work-directories-length to a negative number
;;       ;; to disable that behavior.
;;       ido-auto-merge-work-directories-length -1
;;       ;; By default, ido-mode will ask you if you want to create a new
;;       ;; buffer when you type the name of a buffer that doesn't exist.
;;       ;; Set ido-create-new-buffer to always to always create a new
;;       ;; buffer.
;;       ido-create-new-buffer 'always
;;       ;; By default, ido-mode will open a file in the selected window
;;       ;; *unless* that file is open in another frame, in which case it
;;       ;; will simply raise that frame. Set ido-default-file-method to
;;       ;; 'selected-window to *always* open a file in the selected
;;       ;; window.
;;       ido-default-file-method 'selected-window
;;       ;; ido-default-buffer-method has the same behavior as
;;       ;; ido-default-file-method by default.
;;       ido-default-buffer-method 'selected-window
;;       ido-max-directory-size 100000)
;; (ido-mode 1) ;; TODO: (ido-mode 'both) ?
;; (flx-ido-mode 1)
;; (setq ido-enable-flex-matching t)
;; (setq ido-use-faces nil)

;; show-paren-mode
(setq show-paren-delay 0)
(show-paren-mode 1)

;; uniquify
;; (require 'uniquify)
(setq uniquify-buffer-name-style 'forward)

;; set electric-indent-mode in <= emacs 24.3
; (electric-indent-mode 1)

;; ctags
(require 'ctags)
(setq tags-revert-without-query t)

;; iedit
(require 'iedit)

;; misc config
(fmakunbound 'suspend-frame)
(defalias 'yes-or-no-p 'y-or-n-p)
(setq apropos-do-all t
      sentence-end-double-space nil
      ;; scroll
      scroll-margin 4
      scroll-conservatively 1

      create-lockfiles nil

      mouse-yank-at-point t
      ;; saving
      auto-save-default nil
      save-place-file (concat user-emacs-directory "places")
      backup-directory-alist `(("." . ,(concat user-emacs-directory
					       "backups"))))

;; js-mode
(setq js-indent-level 4)

;; Set up hooks.

(defun my-prog-mode-hook ()
  (setq-default indent-tabs-mode nil)
  ;(sourcegraph-mode 1)
  (local-set-key (kbd "C-a") 'back-to-indentation)
  (local-set-key (kbd "M-m") 'move-beginning-of-line)
  (setq show-trailing-whitespace t))

(defun my-c-mode-hook ()
  (c-set-style "linux")
  (setq-default c-basic-offset 2))

(defun my-c++-mode-hook ()
  (c-set-style "linux")
  (setq c-basic-offset 4))

(defun my-java-mode-hook ()
  (c-set-style "java")
  (setq-default c-basic-offset 4))

(defun my-org-mode-hook ()
  ;;(org-indent-mode 1)
  (org-bullets-mode 1)
  )

(defun my-python-mode-hook ()
  (local-set-key (kbd "<RET>") 'newline-and-indent)
  (local-set-key (kbd "C-j") 'newline))

(defun my-scheme-mode-hook ()
  ;(enable-paredit-mode))
  )

(defun my-emacs-lisp-mode-hook ()
  ;(enable-paredit-mode))
  )

(defun my-go-mode-hook ()
  (local-set-key (kbd "M-.") 'godef-jump)
  ;;(auto-complete-mode 1))
  (set (make-local-variable 'company-backends) '(company-go))
  (company-mode 1)
  )

(defun my-ruby-mode-hook ()
  (set (make-local-variable 'company-backends) '(company-robe))
  (robe-mode 1)
  (company-mode 1)
  )

(defun my-php-mode-hook ()
  (setq c-basic-offset 4)
  (php-enable-pear-coding-style))

(add-hook 'prog-mode-hook 'my-prog-mode-hook)
(add-hook 'c-mode-hook 'my-c-mode-hook)
(add-hook 'c++-mode-hook 'my-c++-mode-hook)
(add-hook 'java-mode-hook 'my-java-mode-hook)
(add-hook 'org-mode-hook 'my-org-mode-hook)
(add-hook 'python-mode-hook 'my-python-mode-hook)
(add-hook 'scheme-mode-hook 'my-scheme-mode-hook)
(add-hook 'emacs-lisp-mode-hook 'my-emacs-lisp-mode-hook)
(add-hook 'go-mode-hook 'my-go-mode-hook)
(add-hook 'go-mode-hook 'go-eldoc-setup)
(add-hook 'javascript-mode-hook 'my-javascript-mode-hook)
(add-hook 'text-mode-hook 'visual-line-mode)
(add-hook 'php-mode-hook 'my-php-mode-hook)
(add-hook 'ruby-mode-hook 'my-ruby-mode-hook)

(provide 'i-mode-config)
;;; i-mode-config.el ends here
