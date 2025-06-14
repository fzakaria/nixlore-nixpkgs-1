From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] treewide: unpin python311
Date: Sat, 14 Jun 2025 09:20:32 +0000
Message-ID: <412204.rc2146787438@nixpkgs.nixlore.dev>
In-Reply-To: <412204.patch.7139b502d10f@nixpkgs.nixlore.dev>
References: <412204@nixpkgs.nixlore.dev> <412204.patch.7139b502d10f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412204#discussion_r2146787438
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
> @@ -40,7 +40,7 @@
>    nix-update-script,
>  }:
>  let
> -  inherit (python311Packages)
> +  inherit (python3Packages)

`shiboken2`
