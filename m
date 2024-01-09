From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.geopandas: 0.14.1 -> 0.14.2
Date: Tue, 09 Jan 2024 14:03:44 +0000
Message-ID: <279713.c1883104903@nixpkgs.nixlore.dev>
In-Reply-To: <279713@nixpkgs.nixlore.dev>
References: <279713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279713#issuecomment-1883104903
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @sikmir , what's the error message for your nixpkgs-review `python310Packages.geopandas` failure ? I see it successfully building in https://github.com/NixOS/nixpkgs/pull/279713/checks?check_run_id=20284486436

That's strange, but `nix build -L .#python310Packages.geopandas` is OK, while `nixpkgs-review pr 279713` shows fails.
