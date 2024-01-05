From: "running-grass" <running-grass@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.codeium: init at 1.6.13
Date: Fri, 05 Jan 2024 11:26:39 +0000
Message-ID: <278201.rc1442765264@nixpkgs.nixlore.dev>
In-Reply-To: <278201.rc1441301238@nixpkgs.nixlore.dev>
References: <278201@nixpkgs.nixlore.dev> <278201.rc1441301238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278201#discussion_r1442765264
X-GitHub-Login: running-grass
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/codeium/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/codeium/default.nix
> @@ -0,0 +1,28 @@
> +{ trivialBuild, fetchFromGitHub, pkgs, lib, }:
> +trivialBuild {

Resolved it with https://github.com/NixOS/nixpkgs/pull/278918
