From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: switch to finalAttrs pattern
Date: Thu, 26 Jun 2025 14:16:09 +0000
Message-ID: <420254.rc2169185047@nixpkgs.nixlore.dev>
In-Reply-To: <420254@nixpkgs.nixlore.dev>
References: <420254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420254#discussion_r2169185047
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aa/aaphoto/package.nix b/pkgs/by-name/aa/aaphoto/package.nix
> @@ -9,7 +9,7 @@
>    llvmPackages,
>  }:
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {

unused
