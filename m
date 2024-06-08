From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ydotool: Make group configurable
Date: Sat, 08 Jun 2024 22:25:53 +0000
Message-ID: <317138.c2156209444@nixpkgs.nixlore.dev>
In-Reply-To: <317138@nixpkgs.nixlore.dev>
References: <317138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317138#issuecomment-2156209444
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using flakes and nix-command, so I use `nix build .#nixosTests.ydotool.headless`.
But `nix-build -A nixosTests.ydotool` (what does this even try to build? `nixosTests.ydotool` is not a derivation) and `nix-build -A nixosTests.ydotool.headless` fail with the same error.
