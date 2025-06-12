From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.mlx: 0.21.1 -> 0.26.3
Date: Thu, 12 Jun 2025 19:33:45 +0000
Message-ID: <410209.c2967952374@nixpkgs.nixlore.dev>
In-Reply-To: <410209@nixpkgs.nixlore.dev>
References: <410209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410209#issuecomment-2967952374
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is fantastic, thank you so much! Welcome to the maintainer team.

I'm sorry this wasn't picked up sooner. Two changes to start with:
1. Could you rebase these atop current `master` please? Some big Darwin changes landed in that time.
2. Release 0.26.1 just came out (probably for Apple's WWDC). Let's update to it.

I also removed github checkouts where we have the package in nixpkgs (this includes the package sources), fixed a redundant `let...in`, and fixed `with lib;` in `meta`. I tested these on a copy of your code and they all work.
