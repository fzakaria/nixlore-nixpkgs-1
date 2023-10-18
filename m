From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tomb: 2.9 -> 2.10
Date: Wed, 18 Oct 2023 05:24:50 +0000
Message-ID: <261750.rc1363198306@nixpkgs.nixlore.dev>
In-Reply-To: <261750.patch.db4c847f8697@nixpkgs.nixlore.dev>
References: <261750@nixpkgs.nixlore.dev> <261750.patch.db4c847f8697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261750#discussion_r1363198306
X-GitHub-Login: cafkafk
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

The formatting here should probably be more consistent
