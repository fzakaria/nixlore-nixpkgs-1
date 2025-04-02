From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] picolibc: init at 1.8.9
Date: Wed, 02 Apr 2025 00:37:05 +0000
Message-ID: <395318.c2770979903@nixpkgs.nixlore.dev>
In-Reply-To: <395318@nixpkgs.nixlore.dev>
References: <395318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395318#issuecomment-2770979903
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> - `nix-build -A pkgsCross.arm-embedded.pkgsLLVM.picolibc` (unsure if this is the right incantation?)

Or at least it did...running it at home the stdenv fails to build :/
