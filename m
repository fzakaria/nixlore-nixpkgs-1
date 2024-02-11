From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-23.11] libgit2: 1.7.1 -> 1.7.2
Date: Sun, 11 Feb 2024 00:23:47 +0000
Message-ID: <287829.r1874282916@nixpkgs.nixlore.dev>
In-Reply-To: <287829@nixpkgs.nixlore.dev>
References: <287829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287829#pullrequestreview-1874282916
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Cherry-picked to release-23.11 for testing, successfully built `passthru.tests` on nixos x86_64 & macos 12 x86_64.

Also built `pkgsStatic`, `pkgsCross.aarch64-multiplatform`, `pkgsi686Linux` variants.

Reviewed-by: risicle <risicle@users.noreply.github.com>
