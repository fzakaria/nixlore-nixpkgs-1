From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typstyle: 0.12.0 -> 0.12.1
Date: Sun, 03 Nov 2024 09:22:37 +0000
Message-ID: <353312.rc1826938175@nixpkgs.nixlore.dev>
In-Reply-To: <353312.rc1826937820@nixpkgs.nixlore.dev>
References: <353312@nixpkgs.nixlore.dev> <353312.rc1826937820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353312#discussion_r1826938175
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typstyle/package.nix b/pkgs/by-name/ty/typstyle/package.nix
> @@ -29,22 +24,6 @@ rustPlatform.buildRustPackage rec {
>      };
>    };
>  
> -  nativeBuildInputs = [

OK, let's wait for the CI and see if it builds without all of this on Darwin.
