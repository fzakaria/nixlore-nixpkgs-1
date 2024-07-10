From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] python312Packages.nose: fix, use pep517 builder
Date: Wed, 10 Jul 2024 09:41:11 +0000
Message-ID: <325935.c2220034019@nixpkgs.nixlore.dev>
In-Reply-To: <325935@nixpkgs.nixlore.dev>
References: <325935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325935#issuecomment-2220034019
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The pynose fork was eventually relicensed LGPL, so that part isn’t an issue. Learning that the `nose/importer.py` change (which was indeed the only part I considered might be copyrightable) was copied without credit from the Python standard library is both unsurprising and concerning to me, though. The functions and documentation there do not seem entirely trivial, and though the Python licence seems perfectly compatible with inclusion in an LGPL codebase, it does require attribution and inclusion of the licence, so If you feel confident in https://github.com/NixOS/nixpkgs/pull/325968 I’d personally be happier going with that approach. I don’t think we need a perfect solution here, just one that’s okay legally and unbreaks a bunch of legacy packages.
