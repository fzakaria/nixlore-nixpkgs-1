From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tomb: 2.9 -> 2.10
Date: Wed, 18 Oct 2023 10:21:19 +0000
Message-ID: <261750.rc1363624808@nixpkgs.nixlore.dev>
In-Reply-To: <261750.rc1363198306@nixpkgs.nixlore.dev>
References: <261750@nixpkgs.nixlore.dev> <261750.rc1363198306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261750#discussion_r1363624808
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tomb/default.nix b/pkgs/os-specific/linux/tomb/default.nix
> @@ -1,16 +1,18 @@
>  { stdenv, lib, fetchFromGitHub, makeWrapper
> -, gettext, zsh, pinentry, cryptsetup, gnupg, util-linux, e2fsprogs, sudo
> +, gettext, zsh, pinentry, cryptsetup, gnupg, libargon2, util-linux, e2fsprogs, sudo
> +, testers
> +, nix-update-script
>  }:

Indeed, thanks for the review. I applied formatting on this file using `nixpkgs-fmt`.
