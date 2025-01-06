From: "itzwam" <itzwam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixel: 4.1.0 -> 5.1.1 + Add Update Script
Date: Mon, 06 Jan 2025 16:03:54 +0000
Message-ID: <369124.rc1904336793@nixpkgs.nixlore.dev>
In-Reply-To: <369124.rc1903200491@nixpkgs.nixlore.dev>
References: <369124@nixpkgs.nixlore.dev> <369124.rc1903200491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369124#discussion_r1904336793
X-GitHub-Login: itzwam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixel/package.nix b/pkgs/by-name/ni/nixel/package.nix
> @@ -2,22 +2,33 @@
> [...]
> +  clang_16,
>    testers,
>    nixel,
>  }:
> -
> -rustPlatform.buildRustPackage rec {
> +let
> +  clang = clang_16;

Will refer to https://github.com/NixOS/nixpkgs/issues/331240#issuecomment-2260565324 since I encountered the same error, when using clang18 and 17
but got no problems using clang16 :+1:
