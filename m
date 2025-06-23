From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibusMinimal: fix cross compilation
Date: Mon, 23 Jun 2025 10:18:58 +0000
Message-ID: <418644.c2995833231@nixpkgs.nixlore.dev>
In-Reply-To: <418644@nixpkgs.nixlore.dev>
References: <418644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418644#issuecomment-2995833231
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tried `nix-build . -A ibus -A ibus.tests -A ibusMinimal -A ibusMinimal.tests  -A pkgsCross.aarch64-multiplatform.ibusMinimal` when cherrypicked on master, all but the nixos test pass, matching hydra https://hydra.nixos.org/build/301066608
