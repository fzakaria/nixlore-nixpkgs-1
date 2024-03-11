From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport staging-23.11] giflib: 5.2.1 -> 5.2.2, apply patch for CVE-2021-40633
Date: Mon, 11 Mar 2024 00:56:05 +0000
Message-ID: <294737.c1987449131@nixpkgs.nixlore.dev>
In-Reply-To: <294737@nixpkgs.nixlore.dev>
References: <294737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294737#issuecomment-1987449131
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cherry-picked to `release-23.11` for testing, built packages from #292893 on macos 12 x86_64 & nixos x86_64. Built `pkgsStatic`, `pkgsCross.aarch64-multiplatform` & `pkgsi686Linux` variants.
