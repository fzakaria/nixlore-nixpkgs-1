From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] treewide: unpin python311
Date: Sat, 14 Jun 2025 09:21:05 +0000
Message-ID: <412204.rc2146787787@nixpkgs.nixlore.dev>
In-Reply-To: <412204.patch.6fb8189cbc12@nixpkgs.nixlore.dev>
References: <412204@nixpkgs.nixlore.dev> <412204.patch.6fb8189cbc12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412204#discussion_r2146787787
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/renderdoc/package.nix b/pkgs/by-name/re/renderdoc/package.nix
> @@ -51,9 +51,9 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>        libXdmcp
>        libpthreadstubs
> -      python311Packages.pyside2
> -      python311Packages.pyside2-tools
> -      python311Packages.shiboken2
> +      python3Packages.pyside2
> +      python3Packages.pyside2-tools
> +      python3Packages.shiboken2

`shiboken2`
