From: "ngn999" <ngn999@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs, (emacs30-nox): emacsPackages no longer visible(?) to emacs
Date: Mon, 24 Mar 2025 14:17:57 +0000
Message-ID: <388829.c2748290987@nixpkgs.nixlore.dev>
In-Reply-To: <388829@nixpkgs.nixlore.dev>
References: <388829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388829#issuecomment-2748290987
X-GitHub-Login: ngn999
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me, it is `org-pomodoro`

```elisp
(use-package org-pomodoro
  :after org-agenda
  :ensure t
  :config
  (setq org-pomodoro-keep-killed-pomodoro-time t)
  ;; Additional org-pomodoro settings...
  :bind (:map org-agenda-mode-map
              ("P" . org-pomodoro)))
```

Details of my configuration is here: https://github.com/NixOS/nixpkgs/pull/387193
