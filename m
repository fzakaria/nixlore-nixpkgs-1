From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libetonyek: fix cross-compilation
Date: Mon, 23 Jun 2025 22:47:40 +0000
Message-ID: <419401.r2951713823@nixpkgs.nixlore.dev>
In-Reply-To: <419401@nixpkgs.nixlore.dev>
References: <419401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419401#pullrequestreview-2951713823
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Fixes `nix-build -A pkgsCross.aarch64-multiplatform.libetonyek` for me.

Consider adding `strictDeps = true;` to prevent regressions.
