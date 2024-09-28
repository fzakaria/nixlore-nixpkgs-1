From: "blanky0230" <blanky0230@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] tuxedo-keyboard: fix compilation for kernel 6.10 and 6.11
Date: Sat, 28 Sep 2024 18:19:20 +0000
Message-ID: <336633.c2380855490@nixpkgs.nixlore.dev>
In-Reply-To: <336633@nixpkgs.nixlore.dev>
References: <336633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336633#issuecomment-2380855490
X-GitHub-Login: blanky0230
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @blanky0230 glad you had time to review - some Tuxedo users like me are waiting for an updated driver 😁

Well. All I can do is look at the nix expressions, build the packages, and see whether the modules do as expected since unfortunately I don't have any tuxedo hardware at my disposal at this time. So I can't say 100% the mods do what they're expected to do with the proper hardware.

As stated at: https://github.com/NixOS/nixpkgs/issues/291669#issuecomment-1981588433

I'd love for @CutestNekoAqua to take over the project. @CutestNekoAqua  Maybe you can combine this PR here with your most relevant / urgent updates from https://github.com/NixOS/nixpkgs/pull/293017 and seize the occasion?

Edit: Because having to wait for 6+ months for me to catch up certainly doesn't sound very satisfying.
