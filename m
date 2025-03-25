From: "proux01" <proux01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: coqPackages.vscoq-language-server: exists in 24.11 but not in unstable?
Date: Tue, 25 Mar 2025 08:57:35 +0000
Message-ID: <391410.c2750547424@nixpkgs.nixlore.dev>
In-Reply-To: <391410@nixpkgs.nixlore.dev>
References: <391410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391410#issuecomment-2750547424
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's probably unrelated to the renaming. It's simply that the last registered version of vscoq is 2.2.1 for Coq 8.20: https://github.com/NixOS/nixpkgs/blob/bc411b49876461723c419c8dacf160aa551b374d/pkgs/development/coq-modules/vscoq-language-server/default.nix#L6
so I guess one needs to update the package to more recent versions (upstream is now 2.2.5)
Alternatively, it remains available in older Coq versions as for instance `coqPackages_8_20.vscoq-language-server`
