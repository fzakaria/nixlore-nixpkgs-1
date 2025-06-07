From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/eval/compare/get-nixos-module-maintainers.nix: init
Date: Sat, 07 Jun 2025 18:22:12 +0000
Message-ID: <413097.c2952853980@nixpkgs.nixlore.dev>
In-Reply-To: <413097@nixpkgs.nixlore.dev>
References: <413097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413097#issuecomment-2952853980
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Eh, no. Integrating this file into maintainers.nix would result in CI actually pinging module maintainers and requesting their review.

I assume your brain did a `s/Inlining/Integrating/`. I [demonstrated](https://github.com/NixOS/nixpkgs/pull/413097#issuecomment-2952798470) that a `import` from nix works.
