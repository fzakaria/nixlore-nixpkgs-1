From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.11] curl: apply patches for CVE-2024-2398 and CVE-2024-2004
Date: Sun, 31 Mar 2024 20:00:01 +0000
Message-ID: <300199.c2028890477@nixpkgs.nixlore.dev>
In-Reply-To: <300199@nixpkgs.nixlore.dev>
References: <300199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300199#issuecomment-2028890477
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cool - my first assumption was it's related to the CVE-2024-2004 fix and the `http` scheme.

Otherwise, successfully built `curl.tests` (apart from nixos-related and haskell test) along with `curlFull.tests.withCheck` on macos 12 x86_64. Built `curl.tests` on nixos x86_64. Built `pkgsStatic`, `pkgsMusl`, `pkgsi686Linux` variants with checks enabled. Built `pkgsCross.aarch64-multiplatform` variant.
