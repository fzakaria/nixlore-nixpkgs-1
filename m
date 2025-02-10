From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pkgsCross.loongarch64-linux.stdenv` broken
Date: Mon, 10 Feb 2025 19:14:49 +0000
Message-ID: <380901.c2648999817@nixpkgs.nixlore.dev>
In-Reply-To: <380901@nixpkgs.nixlore.dev>
References: <380901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380901#issuecomment-2648999817
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Started from 2113dc2020181400045527fac221a30d42100a64 `gcc: gcc13 -> gcc14`. Probably a missing dependency against `loongarch-multilib.h` after https://gcc.gnu.org/git/?p=gcc.git;a=commitdiff;h=3c23183652b5de791ba56fd1d7c14a529dc8ef0d . I'll poke a bit more locally to see if it's an upstream bug or `nixpkgs` deficiency.
