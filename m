From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] traefik: fix cross compilation
Date: Sat, 30 Dec 2023 21:05:52 +0000
Message-ID: <277621.c1872607192@nixpkgs.nixlore.dev>
In-Reply-To: <277621@nixpkgs.nixlore.dev>
References: <277621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277621#issuecomment-1872607192
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 277621` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- traefik

Tested `nix build -L .#pkgsCross.armv7l-hf-multiplatform.traefik`.

Result of `nixpkgs-review pr 277621` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- traefik
