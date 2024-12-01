From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: 0.8.0 -> 0.8.1
Date: Sun, 01 Dec 2024 22:55:03 +0000
Message-ID: <360065.c2510289449@nixpkgs.nixlore.dev>
In-Reply-To: <360065@nixpkgs.nixlore.dev>
References: <360065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360065#issuecomment-2510289449
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just for my own information, is `ruff` used by default in the NixOS test to format and check the python files?

At least in `test-driver`: https://github.com/NixOS/nixpkgs/blob/3a3b818fe26054cea25e9895a86ff3559c218510/nixos/lib/test-driver/default.nix#L68
