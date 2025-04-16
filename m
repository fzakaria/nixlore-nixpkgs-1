From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm.fetchDeps: fix use for cross
Date: Wed, 16 Apr 2025 04:46:47 +0000
Message-ID: <398518.r2770738397@nixpkgs.nixlore.dev>
In-Reply-To: <398518@nixpkgs.nixlore.dev>
References: <398518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398518#pullrequestreview-2770738397
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for fixing it!

I confirm that rebuilding a package's `pnpmDeps` works on native and cross compilation, more specifically `readest.pnpmDeps` and `pkgsCross.aarch64-multiplatform.readest.pnpmDeps`.

I was suspecting something is wrong with how we pass `nodejs`, `pnpm` or how we use the `callPackage` while I was [debugging](https://github.com/gepbird/nixpkgs/tree/pnpm-cross-debug) it and trying to make a minimal repro. Apologies for not keeping you up to date, I was busy with other things.

Reviewed-by: gepbird <gepbird@users.noreply.github.com>
