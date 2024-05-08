From: "ArkieSoft" <ArkieSoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parsec-bin: Add darwin support
Date: Wed, 08 May 2024 05:22:03 +0000
Message-ID: <308204.rc1593398903@nixpkgs.nixlore.dev>
In-Reply-To: <308204.rc1593163741@nixpkgs.nixlore.dev>
References: <308204@nixpkgs.nixlore.dev> <308204.rc1593163741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308204#discussion_r1593398903
X-GitHub-Login: ArkieSoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/parsec/default.nix b/pkgs/applications/misc/parsec/default.nix
> @@ -0,0 +1,4 @@
> +{ targetPlatform, callPackage }:
> +  if targetPlatform.isDarwin
> +  then callPackage ./parsec-bin-darwin.nix { }
> +  else callPackage ./parsec-bin-linux.nix { }

Edited it to put the info on the if then statement
