From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mlibc: init at 7.0.0
Date: Wed, 23 Sep 2026 12:22:14 +0000
Message-ID: <371092.c5794717573@nixpkgs.nixlore.dev>
In-Reply-To: <371092@nixpkgs.nixlore.dev>
References: <371092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371092#issuecomment-5794717573
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've rebased and added a patch for clang, support is already in upstream LLVM since LLVM 21. There's some open PRs that need to be merged for libc++ compatability and with those patches applied `pkgsCross.x86_64-unknown-linux-mlibc.pkgsLLVM.*` works. I would like to merge the rest of LLVM support with a later PR.

I also got Rust with host-tools and std working but that's a looong way off from getting upstreamed. I'm upstreaming the clang patch.
