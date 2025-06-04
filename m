From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.meson-python: disable failing Darwin tests
Date: Wed, 04 Jun 2025 14:22:46 +0000
Message-ID: <413750.c2940239871@nixpkgs.nixlore.dev>
In-Reply-To: <413750@nixpkgs.nixlore.dev>
References: <413750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413750#issuecomment-2940239871
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two things about this change make it less than ideal to merge:

- The upstream conclusion was that we could just make the tests ignore the environment variable
- The change causes a hefty number of rebuilds of already succeding builds on Linux

I propose https://github.com/NixOS/nixpkgs/pull/413899 as an alternative.
