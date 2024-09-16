From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.gn-mode-from-sources: add maintainer
Date: Mon, 16 Sep 2024 14:57:11 +0000
Message-ID: <342253.rc1761325315@nixpkgs.nixlore.dev>
In-Reply-To: <342253.patch.53944b1be1d3@nixpkgs.nixlore.dev>
References: <342253@nixpkgs.nixlore.dev> <342253.patch.53944b1be1d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342253#discussion_r1761325315
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/gn-mode-from-sources/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/gn-mode-from-sources/package.nix

The attr name of this package is `gn-mode-from-sources` to not replace `gn-mode` from MELPA.

So it is better to change the second commit message to `emacs.pkgs.gn-mode-from-sources: add rennsax to maintainers`.  It is even better to use `emacsPackages.gn-mode-from-sources: add rennsax to maintainers` so that our CI builds the package.
