From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] limine: reformat, update, build single arch
Date: Thu, 12 Sep 2024 04:56:59 +0000
Message-ID: <341087.c2345273121@nixpkgs.nixlore.dev>
In-Reply-To: <341087@nixpkgs.nixlore.dev>
References: <341087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341087#issuecomment-2345273121
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@surfaceflinger yes that would be awesome. This is how the limine package must have been done since the beginning, LGTM. I've talked with upstream and they are aware that GCC can't build Limine for risc-v (no PIE support in GCC for riscv64-elf) but otherwise it would be awesome to be able to build with GCC as well.
