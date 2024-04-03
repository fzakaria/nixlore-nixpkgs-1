From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Playwright: browser improvements, update
Date: Wed, 03 Apr 2024 14:34:18 +0000
Message-ID: <298944.rc1549878335@nixpkgs.nixlore.dev>
In-Reply-To: <298944.rc1549867915@nixpkgs.nixlore.dev>
References: <298944@nixpkgs.nixlore.dev> <298944.rc1549867915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298944#discussion_r1549878335
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/playwright-test/default.nix b/pkgs/development/web/playwright-test/default.nix
> @@ -2,7 +2,7 @@
> 
>  {pkgs ? import <nixpkgs> {
>      inherit system;
> -  }, system ? builtins.currentSystem, nodejs ? pkgs."nodejs_18"}:
> +  }, system ? builtins.currentSystem, nodejs ? pkgs."nodejs_14"}:

I got bitten by that in the past. Maybe we can ditch node2nix which I believe is dead, buildNpmPackage has been increasingly good and @lilyinstarlight has done amazing work.
