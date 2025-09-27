From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/misc/nixpkgs add setting nixpkgs.config.allowUnfreePackages = ["list" "of" "packages"]
Date: Sat, 27 Sep 2025 16:22:37 +0000
Message-ID: <396595.c3341895750@nixpkgs.nixlore.dev>
In-Reply-To: <396595@nixpkgs.nixlore.dev>
References: <396595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396595#issuecomment-3341895750
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having some difficulties getting tests to to work that check how nixpkgs evaluates this attribute. I think I can do that as `nixosTests`, but I would like to try this as a unit test that works directly with nixpkgs, not as an integration test that builds a vm to check this (even if that may be simpler to accomplish).

So, can someone give me a hint how to do that, perhaps with some pointers to other similar tests in nixpkgs (sorry, I wasn't able to find any that fit the bill).
