From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-terminal-exec: init at unstable-2023-12-08
Date: Mon, 11 Dec 2023 00:04:41 +0000
Message-ID: <273386.rc1421845168@nixpkgs.nixlore.dev>
In-Reply-To: <273386.patch.6ff039d24c4c@nixpkgs.nixlore.dev>
References: <273386@nixpkgs.nixlore.dev> <273386.patch.6ff039d24c4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273386#discussion_r1421845168
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xd/xdg-terminal-exec/package.nix b/pkgs/by-name/xd/xdg-terminal-exec/package.nix
> @@ -0,0 +1,31 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +}:
> +stdenv.mkDerivation {
> +  pname = "xdg-terminal-exec";
> +  version = "unstable-20231208";

https://github.com/NixOS/nixpkgs/blob/0838486e9183ce39398f01b221766e68b50f405c/pkgs/README.md?plain=1#L353

Date format is wrong. And the new convention sadly doesn't explain what to do when there is *no* latest upstream version ( :confused: ), but inventing some version `0`[`.0`[`.0`]] seems to be the way to go.

(remember to adjust version in commit message as well)
