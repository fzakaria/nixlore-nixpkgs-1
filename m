From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Try to rewrite emacs packages updater.
Date: Tue, 30 Jul 2024 10:55:36 +0000
Message-ID: <330595.c2258066999@nixpkgs.nixlore.dev>
In-Reply-To: <330595@nixpkgs.nixlore.dev>
References: <330595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330595#issuecomment-2258066999
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I was writing this answer (and losing it again due to sleep), ~I discovered that I was not the first one to notice that annoying bug on emacs2nix that duplicates shell-command-plus.~

~https://github.com/nix-community/emacs2nix/issues/60~

About the maintenance issue, I was thinking in Common Lisp initially, but the CL ecosystem in Nixpkgs is too confusing!

Further, Haskell would require a crash course of many potential maintainers here, way more than elisp ones. The single fact [Haskell is not bootstrappable](https://elephly.net/posts/2017-01-09-bootstrapping-haskell-part-1.html) makes things worse.

Python looks more promising.
