From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python3Packages.typeguard: avoid writing bytecode during tests to make reproducible
Date: Tue, 05 Aug 2025 01:39:57 +0000
Message-ID: <390470.c3152985827@nixpkgs.nixlore.dev>
In-Reply-To: <390470@nixpkgs.nixlore.dev>
References: <390470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390470#issuecomment-3152985827
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @natsukium @Hexa I wonder if we could prevent these kind of problems (the python installCheck phase polluting the output) by always setting PYTHONDONTWRITEBYTECODE=1 during that phase, or maybe by making the output read-only before running the checks? That would for example remove the need for the pytestRemoveBytecodePhase.

It is hard to validate general assumptions like that.
