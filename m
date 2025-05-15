From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aioimaplib: disable flaky test
Date: Thu, 15 May 2025 19:04:19 +0000
Message-ID: <405980.c2884805617@nixpkgs.nixlore.dev>
In-Reply-To: <405980@nixpkgs.nixlore.dev>
References: <405980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405980#issuecomment-2884805617
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On the [community builder](https://nix-community.org/infrastructure/#community-builders), which has the relaxed sandbox, it suffices to set `__darwinAllowLocalNetworking = true` and test_idle doesn't need to be disabled.

I had no idea that (the community builder) existed. Thank you. (I also prefer the relaxed sandbox on Darwin, though recent reviewers have had the strict one on and I thought that might be the standard.)

__darwinAllowLocalNetworking set to true. Apologies for the extra work.
