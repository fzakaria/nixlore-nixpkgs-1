From: "Qyriad" <Qyriad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lix: build in release mode with link time optimizations
Date: Fri, 24 May 2024 01:11:10 +0000
Message-ID: <314071.r2075412925@nixpkgs.nixlore.dev>
In-Reply-To: <314071@nixpkgs.nixlore.dev>
References: <314071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314071#pullrequestreview-2075412925
X-GitHub-Login: Qyriad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Doesn't build on macOS; we were pretty sure LTO was just busted on macOS in Nixpkgs?
[lix-lto-aarch64-darwin.log](https://github.com/NixOS/nixpkgs/files/15425634/lix-lto-aarch64-darwin.log)
