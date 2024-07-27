From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Package.sure: drop nose dependency
Date: Sat, 27 Jul 2024 01:51:40 +0000
Message-ID: <330012.r2202904506@nixpkgs.nixlore.dev>
In-Reply-To: <330012@nixpkgs.nixlore.dev>
References: <330012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330012#pullrequestreview-2202904506
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I built `python{311,312}Packages.sure` on `x86_64-darwin`, `x86_64-linux`, and `aarch64-linux`. Since thousands of packages depend on this one, I haven’t tested the full tree, but as this is a tests‐only change it shouldn’t propagate further. Retargetting to `staging` for the merge.

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
