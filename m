From: "crabm4n" <crabm4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Veloren on Darwin
Date: Mon, 13 Jan 2025 22:40:42 +0000
Message-ID: <372702.c2588376071@nixpkgs.nixlore.dev>
In-Reply-To: <372702@nixpkgs.nixlore.dev>
References: <372702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372702#issuecomment-2588376071
X-GitHub-Login: crabm4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> however the package build is currently encountering [this issue](https://github.com/yoanlcq/vek/issues/96) on all platforms.

Veloren doesn't support building on the latest rust nightly (and likely wont for a while, because of how often things break there), instead we use a pinned nightly toolchain which is currently `2024-07-07` (also found in the `rust-toolchain` at the root of the veloren repository). I'm not familiar with the nix packaging system at all so this might not help, but I thought I'd add it anyways ;)

@TomaSajt
