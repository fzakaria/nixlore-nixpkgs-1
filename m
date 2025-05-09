From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cg3: 1.3.9 -> 1.5.1
Date: Fri, 09 May 2025 06:49:42 +0000
Message-ID: <399616.rc2081043496@nixpkgs.nixlore.dev>
In-Reply-To: <399616.patch.7ddea363380b@nixpkgs.nixlore.dev>
References: <399616@nixpkgs.nixlore.dev> <399616.patch.7ddea363380b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399616#discussion_r2081043496
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cg/cg3/package.nix b/pkgs/by-name/cg/cg3/package.nix
> @@ -7,34 +7,38 @@
> [...]
> +  sqlite,
>  }:
>  
>  let
>    cg3 = stdenv.mkDerivation rec {
>      pname = "cg3";
> -    version = "1.3.9";
> +    version = "1.5.1";

The let in statement is useless and we can migrate to finalAttrs pattern.
