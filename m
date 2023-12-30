From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] micro: fix cross compilation
Date: Sat, 30 Dec 2023 20:50:44 +0000
Message-ID: <277623.c1872604230@nixpkgs.nixlore.dev>
In-Reply-To: <277623@nixpkgs.nixlore.dev>
References: <277623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277623#issuecomment-1872604230
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 277623` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- micro

Tested `nix build -L .#pkgsCross.armv7l-hf-multiplatform.micro`.

Result of `nixpkgs-review pr 277623` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- micro
