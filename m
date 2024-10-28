From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smlnj: 110.95 -> 110.99.6.1
Date: Mon, 28 Oct 2024 15:43:08 +0000
Message-ID: <329975.c2441950449@nixpkgs.nixlore.dev>
In-Reply-To: <329975@nixpkgs.nixlore.dev>
References: <329975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329975#issuecomment-2441950449
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should be fixed now.
Regarding the update script, I have a Perl script that I can use to manually update the nix file, but unfortunately there aren't many examples of packages with update scripts which have multiple hashes to update. Can take a look [here](https://github.com/Skyb0rg007/nixpkgs/blob/smlnj-updater/pkgs/development/compilers/smlnj/updater.pl) if that's something worthwhile to add, though with SML/NJ only updating once a month it's fine to keep it manual for now.
