From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Development shell with a pinned nixfmt
Date: Wed, 07 Aug 2024 01:41:45 +0000
Message-ID: <322512.c2272458564@nixpkgs.nixlore.dev>
In-Reply-To: <322512@nixpkgs.nixlore.dev>
References: <322512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322512#issuecomment-2272458564
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais Oh damn, yeah that's something that didn't occur to me in advance. Looks like `nix-shell . -A $pkg` works, which seems satisfactory to me. But we could also make `nix-shell -A pkgs.$pkg` work using `passthru.pkgs = import ./.` in `shell.nix`.
