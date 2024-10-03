From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Kernel updates for 2024-09-30
Date: Thu, 03 Oct 2024 11:59:50 +0000
Message-ID: <345534.c2391238381@nixpkgs.nixlore.dev>
In-Reply-To: <345534@nixpkgs.nixlore.dev>
References: <345534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345534#issuecomment-2391238381
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I reproduce the same `error: unused option: RUST` on the current `staging-next` (01dfa6bca5da1b7acc5b0419fdc625c6d5053bb5).

EDIT: all required binaries are in cache.nixos.org already (for x86_64), so it's easy to play with.
