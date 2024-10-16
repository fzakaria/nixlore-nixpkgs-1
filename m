From: "minhtrancccp" <minhtrancccp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `'targetPlatforms' missing` when `nixos-rebuild` with `nixpkgs` >= `nixos-unstable` in flake
Date: Wed, 16 Oct 2024 20:35:04 +0000
Message-ID: <348832.c2417899055@nixpkgs.nixlore.dev>
In-Reply-To: <348832@nixpkgs.nixlore.dev>
References: <348832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348832#issuecomment-2417899055
X-GitHub-Login: minhtrancccp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please report to wherever your rustc comes from. They should provide `targetPlatforms` and `badTargetPlatforms` attributes listing which platform doubles their rustc can build for.

per the maintainer's response, i will close this issue. if anyone else faces the same error, check if any of the flakes has `rustPlatform*`, and report the issue to the rust-providing input of that flake (e.g. nix-community/fenix#174).
