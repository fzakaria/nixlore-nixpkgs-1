From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aflplusplus: 4.10c -> 4.20c
Date: Mon, 15 Jul 2024 21:29:59 +0000
Message-ID: <305773.c2229474422@nixpkgs.nixlore.dev>
In-Reply-To: <305773@nixpkgs.nixlore.dev>
References: <305773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305773#issuecomment-2229474422
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @doronbehar I noticed a depreciated `replace` (substitueInPlace) while building, may I modernize the derivation a bit?

Yea sure go ahead. I'd recommend do so in a separate commit, and before the update commit.
