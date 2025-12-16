From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packages with meta.license as string are always considered as free
Date: Tue, 16 Dec 2025 17:30:52 +0000
Message-ID: <269788.c3661644621@nixpkgs.nixlore.dev>
In-Reply-To: <269788@nixpkgs.nixlore.dev>
References: <269788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269788#issuecomment-3661644621
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To my knowledge the only packages still having a stringy license are all packages in `nodePackages` which is on its way out (#229475) and some in `haskellPackages` for which i have a pr (https://github.com/NixOS/cabal2nix/pull/677) in cable2nix open to fix, after those 2 are done im planning on removing support for stringy licenses in `check-meta.nix`.
