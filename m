From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Playwright: browser improvements, update
Date: Wed, 03 Apr 2024 14:55:46 +0000
Message-ID: <298944.rc1549915016@nixpkgs.nixlore.dev>
In-Reply-To: <298944.rc1549867915@nixpkgs.nixlore.dev>
References: <298944@nixpkgs.nixlore.dev> <298944.rc1549867915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298944#discussion_r1549915016
X-GitHub-Login: phaer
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

Okay, I can give it a try in the next days or so. But if someone else, who is a bit more accustomed to nixpkgs nodejs ecosystem wants to fix this, I'd be very grateful. Maintainer edits on this PR are open, but linking your personal branch would work as well :)
