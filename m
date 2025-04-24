From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] llvmPackages.bolt: add experimental bolt hook
Date: Thu, 24 Apr 2025 14:05:36 +0000
Message-ID: <375435.rc2058535502@nixpkgs.nixlore.dev>
In-Reply-To: <375435.rc1923669744@nixpkgs.nixlore.dev>
References: <375435@nixpkgs.nixlore.dev> <375435.rc1923669744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375435#discussion_r2058535502
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -211,6 +211,20 @@ let
>        };
>      };
>  
> +    pkgsBolt = nixpkgsFun {

I thought it was resolved because it sounded like Alyssa agreed to the variants overlay.
