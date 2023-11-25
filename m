From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] python311Packages.pydantic: 1.10.12 -> 2.3.0
Date: Sat, 25 Nov 2023 11:22:17 +0000
Message-ID: <269633.c1826285168@nixpkgs.nixlore.dev>
In-Reply-To: <269633@nixpkgs.nixlore.dev>
References: <269633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269633#issuecomment-1826285168
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should also help with `python3Packages.pydantic-extra-types` (see [Hydra failure logs](https://hydra.nixos.org/build/240532761/nixlog/1)).

Which is only broken because I introduced it before reverting pydantic back to 1.x.
