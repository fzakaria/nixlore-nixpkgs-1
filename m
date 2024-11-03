From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typstyle: 0.12.0 -> 0.12.1
Date: Sun, 03 Nov 2024 09:20:40 +0000
Message-ID: <353312.rc1826937891@nixpkgs.nixlore.dev>
In-Reply-To: <353312.rc1826937820@nixpkgs.nixlore.dev>
References: <353312@nixpkgs.nixlore.dev> <353312.rc1826937820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353312#discussion_r1826937891
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typstyle/package.nix b/pkgs/by-name/ty/typstyle/package.nix
> @@ -29,22 +24,6 @@ rustPlatform.buildRustPackage rec {
>      };
>    };
>  
> -  nativeBuildInputs = [

Good question. Maybe it has not be required for a few versions.
I tested the binary and was able to format a file just fine.
