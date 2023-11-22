From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-serve: fix module compatibility with unflaked Nix
Date: Wed, 22 Nov 2023 21:24:47 +0000
Message-ID: <269280.c1823530245@nixpkgs.nixlore.dev>
In-Reply-To: <269280@nixpkgs.nixlore.dev>
References: <269280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269280#issuecomment-1823530245
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Successfully ran `nixosTests.nix-serve` with `nix.package = pkgs.nix_2_3;` added to the VM config. Also, validated the test still is the same when Nix is left to the default.
