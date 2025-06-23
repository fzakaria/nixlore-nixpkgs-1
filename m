From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libe-book: fix cross-compilation
Date: Mon, 23 Jun 2025 22:39:00 +0000
Message-ID: <419393.r2951692262@nixpkgs.nixlore.dev>
In-Reply-To: <419393@nixpkgs.nixlore.dev>
References: <419393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419393#pullrequestreview-2951692262
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This fixes `nix-build -A pkgsCross.aarch64-multiplatform.libe-book` for me.

Maybe consider adding `strictDeps = true;` to prevent regressions.
