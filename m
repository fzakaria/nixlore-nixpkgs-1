From: "usertam" <usertam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] freeimage: unstable-2021-11-01 -> 3.18.0-unstable-2024-04-18
Date: Fri, 21 Mar 2025 11:31:27 +0000
Message-ID: <369766.rc2007388584@nixpkgs.nixlore.dev>
In-Reply-To: <369766.rc2006672146@nixpkgs.nixlore.dev>
References: <369766@nixpkgs.nixlore.dev> <369766.rc2006672146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369766#discussion_r2007388584
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freeimage/package.nix b/pkgs/by-name/fr/freeimage/package.nix
> @@ -14,17 +14,16 @@
> [...]
>    fixDarwinDylibNames,
> -  autoSignDarwinBinariesHook,
>  }:
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "freeimage";
> -  version = "unstable-2021-11-01";
> +  version = "unstable-2024-04-18";

Thanks!
