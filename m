From: "jwillikers" <jwillikers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tomlcpp: fix cross compilation
Date: Mon, 28 Oct 2024 18:50:26 +0000
Message-ID: <351896.c2442371994@nixpkgs.nixlore.dev>
In-Reply-To: <351896@nixpkgs.nixlore.dev>
References: <351896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351896#issuecomment-2442371994
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed this fixes cross-compiling.
Commands run:

```
nixpkgs-review pr 351896
nix build ./nixpkgs#pkgsCross.aarch64-multiplatform.tomlcpp
```
