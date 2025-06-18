From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git: reorder and tidy build process
Date: Wed, 18 Jun 2025 16:03:17 +0000
Message-ID: <370888.rc2154992216@nixpkgs.nixlore.dev>
In-Reply-To: <370888.rc2154745667@nixpkgs.nixlore.dev>
References: <370888@nixpkgs.nixlore.dev> <370888.rc2154745667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370888#discussion_r2154992216
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git/default.nix b/pkgs/applications/version-management/git/default.nix
> @@ -382,8 +379,7 @@ stdenv.mkDerivation (finalAttrs: {
>          ''
>        else
>          ''
> -          # replace git-svn by notification script
> -          notSupported $out/libexec/git-core/git-svn
> +          rm -f $out/libexec/git-core/git-svn

Thanks for testing! Let's hope this is now super solid to merge!
