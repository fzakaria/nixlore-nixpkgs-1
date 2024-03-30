From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curl: 8.6.0 -> 8.7.1
Date: Sat, 30 Mar 2024 05:15:44 +0000
Message-ID: <299580.c2027920863@nixpkgs.nixlore.dev>
In-Reply-To: <299580@nixpkgs.nixlore.dev>
References: <299580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299580#issuecomment-2027920863
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Successfully built all relevant `curl.tests` (apart from haskell one, ghc too big for me) and `curlFull.tests.withCheck` on macos 12 x86_64.

Also built equivalent for, nixos x86_64, along with `pkgsStatic`, `pkgsMusl`, `pkgsCross.aarch64-multiplatform`, `pkgsi686Linux` variants of `curl.tests.withCheck` and `pkgsMusl`, `pkgsCross.aarch64-multiplatform`, `pkgsi686Linux` variants of `curlFull.tests.withCheck`.
