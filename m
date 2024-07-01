From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spades: 3.15.5 -> 4.0.0
Date: Mon, 01 Jul 2024 15:42:18 +0000
Message-ID: <320502.c2200490735@nixpkgs.nixlore.dev>
In-Reply-To: <320502@nixpkgs.nixlore.dev>
References: <320502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320502#issuecomment-2200490735
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have successfully built:

> nix build .#pkgsCross.aarch64-multiplatform.spades

Meaning, "aarch64-linux" platform is supported but unlisted.

When adding it, respect alphabetical order.
