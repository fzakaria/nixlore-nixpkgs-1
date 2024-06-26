From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefly-iii: Streamlined Derivation
Date: Wed, 26 Jun 2024 11:49:22 +0000
Message-ID: <322199.c2191495675@nixpkgs.nixlore.dev>
In-Reply-To: <322199@nixpkgs.nixlore.dev>
References: <322199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322199#issuecomment-2191495675
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There's no way that I'm aware of of getting the Crowdin translations. Upstream uses a script for it which we can also use, but we'd need to be code owners for that. I tried looking at multiple ways of doing it and concluded the only way of getting the translations is to download the built package, remove the built stuff and then rebuild, which is excessive, imo.

Yeah. That's what I thought, too. Unfortunate, but I guess for now English has to suffice.
