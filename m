From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: trivialBuild should retire in favor of melpaBuild
Date: Mon, 30 Dec 2024 17:35:26 +0000
Message-ID: <278925.c2565749647@nixpkgs.nixlore.dev>
In-Reply-To: <278925@nixpkgs.nixlore.dev>
References: <278925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278925#issuecomment-2565749647
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bug you mention is that Emacs lisp packages built by `elpaBuild` have `emacs` itself in their closures.  This bug have already [been] [fixed], which means `nixos-24.11` and `nixos-unstable` do not have this bug.  If you are using older nixos releases, one way to fix the bug is to use Emacs lisp packages from [emacs-overlay].

If you want to discuss this bug future, please open a new issue.

[been]: https://github.com/nix-community/emacs2nix/pull/72
[fixed]: https://github.com/NixOS/nixpkgs/pull/331025
[emacs-overlay]: https://github.com/nix-community/emacs-overlay
