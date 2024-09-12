From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] limine: reformat, update, build single arch
Date: Thu, 12 Sep 2024 18:14:30 +0000
Message-ID: <341087.c2346946582@nixpkgs.nixlore.dev>
In-Reply-To: <341087@nixpkgs.nixlore.dev>
References: <341087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341087#issuecomment-2346946582
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm closing #338953 in favor of this

> Is there enough in the pkgsi686Linux cache for it to be reasonable to get limine from there?

Not sure
> Having a list of targets to build (which could currently exclude RISC-V) sounds reasonable though. It might be worth looking at the QEMU expression here for inspiration on how to handle target lists.

IIRC, only GCC has issues with RISC-V, which is an issue with GCC itself, so it would be best to keep RISC-V in the list of targets to build when building with Clang
> focusing on the OS developer use‐case.

I agree with @phip1611 on this, it is entirely possible to support both, and in fact the use-cases aren't that much different other than a few QoL changes for the OSdev use-case.
