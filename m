From: "Titaniumtown" <Titaniumtown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `srcOnly` does not work with `stdenvAdapters` which set `env.NIX_CFLAGS_COMPILE`
Date: Fri, 23 Aug 2024 14:19:22 +0000
Message-ID: <269539.c2307195258@nixpkgs.nixlore.dev>
In-Reply-To: <269539@nixpkgs.nixlore.dev>
References: <269539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269539#issuecomment-2307195258
X-GitHub-Login: Titaniumtown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce with `(self: super: { stdenv = super.impureUseNativeOptimizations super.stdenv; })` as a system-level overlay.
