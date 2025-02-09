From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpftools: fix cross for riscv64-linux
Date: Sun, 09 Feb 2025 21:10:36 +0000
Message-ID: <371240.c2646602413@nixpkgs.nixlore.dev>
In-Reply-To: <371240@nixpkgs.nixlore.dev>
References: <371240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371240#issuecomment-2646602413
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like the patches in here don't apply anymore after #369357 was merged a while ago.

At least I can only get past `bpftools`'s patch phase by removing all 4 patches, the 3 added here and `include-asm-types-for-ppc64le.patch` as well.

I am currently trying to build it both native and cross.
