From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-espflash: rename to espflash
Date: Mon, 05 Feb 2024 01:44:27 +0000
Message-ID: <286386.rc1477557125@nixpkgs.nixlore.dev>
In-Reply-To: <286386.patch.5d2447e1c05a@nixpkgs.nixlore.dev>
References: <286386@nixpkgs.nixlore.dev> <286386.patch.5d2447e1c05a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286386#discussion_r1477557125
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -31287,10 +31287,6 @@ with pkgs;
>  
>    espeakup = callPackage ../applications/accessibility/espeakup { };
>  
> -  espflash = callPackage ../development/embedded/espflash {

We might want to add an entry to `pkgs/top-level/aliases.nix` instead.
