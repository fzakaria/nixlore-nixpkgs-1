From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.codeium: init at 1.6.13
Date: Fri, 05 Jan 2024 13:06:51 +0000
Message-ID: <278201.rc1442852813@nixpkgs.nixlore.dev>
In-Reply-To: <278201.rc1441301238@nixpkgs.nixlore.dev>
References: <278201@nixpkgs.nixlore.dev> <278201.rc1441301238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278201#discussion_r1442852813
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/codeium/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/codeium/default.nix
> @@ -0,0 +1,28 @@
> +{ trivialBuild, fetchFromGitHub, pkgs, lib, }:
> +trivialBuild {

@jian-lin here is:
https://github.com/NixOS/nixpkgs/issues/278925

Feel free to stack issues and use it to track down them
