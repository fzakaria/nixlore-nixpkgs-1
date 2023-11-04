From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.adjusttext: 0.8.0 -> 0.8.1
Date: Sat, 04 Nov 2023 01:49:09 +0000
Message-ID: <265352.c1793294086@nixpkgs.nixlore.dev>
In-Reply-To: <265352@nixpkgs.nixlore.dev>
References: <265352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265352#issuecomment-1793294086
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 265352` at 64a4d3b4 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python310Packages.rlax
- python311Packages.rlax

  4 packages failed to build:

- python310Packages.bsuite
- python310Packages.plotnine <https://gist.github.com/natsukium/c8d362cdcdfd336bc6b9ad1e29d4fcd7>
- python311Packages.bsuite
- python311Packages.plotnine <https://gist.github.com/natsukium/42c18809a5470ed41ae5fb98231cbca7>

  2 packages built successfully:

- python310Packages.adjusttext
- python311Packages.adjusttext

plotnine is already broken on master.
