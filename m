From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emacs: let nix build for manualPackages fail if native-comp fails
Date: Mon, 19 Aug 2024 13:37:30 +0000
Message-ID: <335440.rc1721804369@nixpkgs.nixlore.dev>
In-Reply-To: <335440.patch.b9073bef290c@nixpkgs.nixlore.dev>
References: <335440@nixpkgs.nixlore.dev> <335440.patch.b9073bef290c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335440#discussion_r1721804369
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix

This is a pretty safe PR because it does not break packages.

Two things worth discussion are
- should the deprecated `matrix-client` be dropped?
- do we want to make `nix build` fail if there are native compilation errors?  The PR only deals with manualPackages.  Doing so for all packages is tracked in https://github.com/NixOS/nixpkgs/issues/335442.

WDYT?
