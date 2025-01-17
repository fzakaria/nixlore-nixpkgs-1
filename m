From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodejs on RISC-V (RV64GC)
Date: Fri, 17 Jan 2025 23:29:40 +0000
Message-ID: <374456.c2599369625@nixpkgs.nixlore.dev>
In-Reply-To: <374456@nixpkgs.nixlore.dev>
References: <374456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374456#issuecomment-2599369625
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately, after cherry-picking [#371908](https://github.com/NixOS/nixpkgs/pull/371908) on master the checkPhase fails

We probably need this patch: https://github.com/nodejs/node/commit/d0ff34f4b690ad49c86b6df8fd424f39d183e1a6
