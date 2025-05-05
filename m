From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aiohttp-swagger: fix tests
Date: Mon, 05 May 2025 12:56:53 +0000
Message-ID: <391551.c2850913319@nixpkgs.nixlore.dev>
In-Reply-To: <391551@nixpkgs.nixlore.dev>
References: <391551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391551#issuecomment-2850913319
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jopejoe1 I'm sorry to bother but seems like this fixes tests for `python3Packages.aiohttp-swagger` which [you recently disabled](https://github.com/NixOS/nixpkgs/commit/ba4935b9cb914b0697147ffd71a376ea37eb7a36). Can you take a look?

I rebased the branch on the last commit before deleting tests and it built successfully.
