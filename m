From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] llvmPackages.bolt: add experimental bolt hook
Date: Sat, 26 Apr 2025 15:48:12 +0000
Message-ID: <375435.rc2061411069@nixpkgs.nixlore.dev>
In-Reply-To: <375435.rc1923669744@nixpkgs.nixlore.dev>
References: <375435@nixpkgs.nixlore.dev> <375435.rc1923669744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375435#discussion_r2061411069
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -211,6 +211,20 @@ let
>        };
>      };
>  
> +    pkgsBolt = nixpkgsFun {

I still don't really like adding new ones, but not enough to really object if it can't be used within Nixpkgs.
