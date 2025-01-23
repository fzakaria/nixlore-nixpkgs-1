From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swayfx-unwrapped: backport fix to support updated libinput
Date: Thu, 23 Jan 2025 19:17:47 +0000
Message-ID: <376189.c2610821217@nixpkgs.nixlore.dev>
In-Reply-To: <376189@nixpkgs.nixlore.dev>
References: <376189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376189#issuecomment-2610821217
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> approving the patch (not familiar with the nixos test framework)

you can test by running `nix build github:lordgrimmauld/nixpkgs/swayfx-fix#nixosTests.swayfx` (or equivalent), nixos tests are simply outputs of the flake if you know where to poke.
