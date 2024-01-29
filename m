From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] angband: add meta.platforms, use finalAttrs pattern
Date: Mon, 29 Jan 2024 16:56:13 +0000
Message-ID: <283592.c1915160385@nixpkgs.nixlore.dev>
In-Reply-To: <283592@nixpkgs.nixlore.dev>
References: <283592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283592#issuecomment-1915160385
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The package fails to build on x86_64-darwin: probably `darwin.apple_sdk_11_0.stdenv` could help?

I did some extra testing.
- `master` builds fine on `x86_64-darwin` (vm),  fails on my `aarch64-darwin` (2021 M1 MacBook Pro 14')
- this pr fails to build on `x86_64-darwin`, succeeds on my `aarch64-darwin`
 
maybe there is something sketchy going on with darwin toolchain
