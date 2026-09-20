From: "km-clay" <km-clay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thtk: init at 12-unstable-2025-05-06
Date: Sun, 20 Sep 2026 23:42:48 +0000
Message-ID: <360147.c5753602273@nixpkgs.nixlore.dev>
In-Reply-To: <360147@nixpkgs.nixlore.dev>
References: <360147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360147#issuecomment-5753602273
X-GitHub-Login: km-clay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@theobori hi, I just opened a PR (thpatch/thtk#143) that fixes the cmake/pkg-config issue that necessitated the `//nix` workaround in `postInstall`.

The flake included in that PR is derived from your derivation here, so thanks for writing it. Anything I can do to help get this one moving? Glad to co-maintain if you'd like a second name on it.
