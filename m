From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs.pkgs.gn-mode: init
Date: Sun, 15 Sep 2024 23:01:50 +0000
Message-ID: <342124.rc1760379254@nixpkgs.nixlore.dev>
In-Reply-To: <342124@nixpkgs.nixlore.dev>
References: <342124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342124#discussion_r1760379254
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/gn-mode/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/gn-mode/package.nix

What about not replacing the existing `gn-mdoe` from `melpaPackages` by changing the attr name (directory name) of this package from `gn-mode` to `gn-mode-google` (or something else)?
