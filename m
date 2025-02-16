From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: upgrade to repository2-3
Date: Sun, 16 Feb 2025 01:58:57 +0000
Message-ID: <360151.c2661187956@nixpkgs.nixlore.dev>
In-Reply-To: <360151@nixpkgs.nixlore.dev>
References: <360151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360151#issuecomment-2661187956
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahhhhhh it's even worse. Old packages are sometimes truly ambiguous about whether they're for x86-64 Darwin or aarch64 Darwin. I guess on Darwin we could do "all" for the default arch due to Rosetta. On Linux they've never shipped aarch64 binaries so it's at least less ambiguous.
