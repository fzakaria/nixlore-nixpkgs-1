From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pkgsCross.loongarch64-linux.stdenv` broken
Date: Mon, 10 Feb 2025 14:10:57 +0000
Message-ID: <380901.c2648108342@nixpkgs.nixlore.dev>
In-Reply-To: <380901@nixpkgs.nixlore.dev>
References: <380901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380901#issuecomment-2648108342
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seemingly recent regression: https://hydra.nixos.org/job/nixpkgs/cross-trunk/loongarch64-linux.gmp.x86_64-linux

Let's see what bisect says.
