From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: `withPackages` doesn't work with Doom Emacs
Date: Sun, 19 Nov 2023 12:08:19 +0000
Message-ID: <267548.c1817835359@nixpkgs.nixlore.dev>
In-Reply-To: <267548@nixpkgs.nixlore.dev>
References: <267548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267548#issuecomment-1817835359
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Judging by the code, Doom makes the assumption that the first `load-path` directory has the site-lisp inside it but `withPackages` doesn't provide it. Do you think that complying with that and adding/linking `XXXX-emacs-packages-deps/share/emacs/site-lisp` to `XXXX-emacs-with-packages-29.1/share/emacs/site-lisp` derivation would be a good idea?
