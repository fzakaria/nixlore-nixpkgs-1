From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Playwright: browser improvements, update
Date: Tue, 09 Apr 2024 08:13:20 +0000
Message-ID: <298944.rc1557179602@nixpkgs.nixlore.dev>
In-Reply-To: <298944.rc1549867915@nixpkgs.nixlore.dev>
References: <298944@nixpkgs.nixlore.dev> <298944.rc1549867915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298944#discussion_r1557179602
X-GitHub-Login: kalekseev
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

updated #302759 to output playwright binary that should replace existing playwright-test
