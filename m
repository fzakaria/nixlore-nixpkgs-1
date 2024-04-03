From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Playwright: browser improvements, update
Date: Wed, 03 Apr 2024 14:39:43 +0000
Message-ID: <298944.rc1549887523@nixpkgs.nixlore.dev>
In-Reply-To: <298944.rc1549867915@nixpkgs.nixlore.dev>
References: <298944@nixpkgs.nixlore.dev> <298944.rc1549867915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298944#discussion_r1549887523
X-GitHub-Login: pbek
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

`nodejs_14` isn't even in NixOS unstable anymore (neither is `nodejs_16`), I had to rip it out of things I needed it for too by reimplementing everything for newer Node.js versions. 😅
