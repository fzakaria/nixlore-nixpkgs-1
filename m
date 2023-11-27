From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: `withPackages` doesn't work with Doom Emacs
Date: Mon, 27 Nov 2023 13:43:38 +0000
Message-ID: <267548.c1827859308@nixpkgs.nixlore.dev>
In-Reply-To: <267548@nixpkgs.nixlore.dev>
References: <267548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267548#issuecomment-1827859308
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>   (load "/nix/store/4sbqs4ksaf7kcv0nh96s0qwkig4zxzcq-emacs-with-packages-29.1/share/emacs/site-lisp/site-start"))

@azahi Is it a typo?  It should be `(load "nix/store/hash-emacs-version/share/emacs/site-lisp/site-start")` and it is on my machine.
