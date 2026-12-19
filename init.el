;; -*- lexical-binding: t -*-

(setq make-backup-files nil)

(set-language-environment "UTF-8")
(prefer-coding-system 'utf-8)
(set-selection-coding-system 'utf-8)
(set-clipboard-coding-system 'utf-8)

(setq x-select-request-type '(UTF8_STRING STRING))

;; Emacs adds `custom' settings in the init file by default. Run this file
;; without this segment to see what that means.
;; Put those away in "custom.el".
(setq custom-file (concat user-emacs-directory "custom.el"))
(load custom-file :noerror)

;; the code below was copied from protesilaos emacs config
(setq gc-cons-threshold most-positive-fixnum)
(setq gc-cons-percentage 0.5)

;; use ESC as C-g as I'm used to esc as cancel
(define-key key-translation-map (kbd "ESC") (kbd "C-g"))

(global-set-key (kbd "<f5>") #'compile)

;; stop ctrl-z to minimize emacs
(global-unset-key (kbd "C-z"))
(global-unset-key (kbd "C-x C-z"))

(menu-bar-mode -1)
(tool-bar-mode -1)
(scroll-bar-mode -1)
(global-auto-revert-mode 1)
(global-hl-line-mode 1)
(delete-selection-mode 1)

(setq-default indent-tabs-mode nil)
(setq-default tab-width 2)

(setq ring-bell-function 'ignore)

;; better c comment in my opinion
(add-hook 'c-mode-hook
          (lambda ()
            (c-toggle-comment-style -1)))

(load-theme 'modus-vivendi-tinted t)

(setq-default tab-width 2)

(set-face-attribute 'default nil :height 150)

(setq package-archives
      '(("melpa" . "https://melpa.org/packages/")
        ("gnu" . "https://elpa.gnu.org/packages/")
        ("nongnu" . "https://elpa.nongnu.org/nongnu/")))

(require 'package)
(package-initialize)
(custom-set-variables '(use-package-enable-imenu-support t))
(eval-when-compile (require 'use-package))
(setq package-enable-at-startup t)
(setq package-quickstart t)

(add-hook 'prog-mode-hook
          (lambda ()
            (add-hook 'before-save-hook 'delete-trailing-whitespace nil t)))

(setq dired-dwim-target t)

(use-package which-key
  :ensure t
  :init
  (which-key-mode))

(use-package go-ts-mode
  :config
  (setq go-ts-mode-indent-offset 2))

(use-package magit
  :ensure t
  :config
  (setq magit-display-buffer-function #'magit-display-buffer-fullframe-status-v1))

(defun my-comment-region-or-line ()
  "Comment or uncomment region, or current line."
  (interactive)
  (if (use-region-p)
      (comment-or-uncomment-region
       (region-beginning)
       (region-end))
    (comment-or-uncomment-region
     (line-beginning-position)
     (line-end-position))))

(define-key prog-mode-map (kbd "C-c C-c") #'my-comment-region-or-line)

(add-to-list 'auto-mode-alist '("\\.ts\\'" . typescript-ts-mode))

(use-package emmet-mode
  :ensure t
  :config
  (add-hook 'web-mode-hook 'emmet-mode)
  (add-hook 'mhtml-mode-hook 'emmet-mode)
  (add-hook 'sgml-mode-hook 'emmet-mode)
  (add-hook 'css-mode-hook 'emmet-mode))

(use-package web-mode
  :ensure t
  :config
  (setq web-mode-markup-indent-offset 2)
  (setq web-mode-css-indent-offset 2)
  (setq web-mode-code-indent-offset 2)
  (setq web-mode-comment-style 2)
  (setq web-mode-enable-css-colorization t)
  (setq web-mode-script-padding 2)
  (setq web-mode-enable-front-matter-block t)
  (setq web-mode-enable-comment-keywords t)
  (setq web-mode-enable-current-element-highlight t)
  (add-to-list 'auto-mode-alist '("\\.html\\'" . web-mode))
  (add-to-list 'auto-mode-alist '("\\.astro\\'" . web-mode))
  (add-to-list 'auto-mode-alist '("\\.svelte\\'" . web-mode)))
