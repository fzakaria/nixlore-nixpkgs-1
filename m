From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-23.11] libssh2: apply patch for CVE-2023-48795
Date: Tue, 26 Dec 2023 02:02:03 +0000
Message-ID: <276505.r1795994414@nixpkgs.nixlore.dev>
In-Reply-To: <276505@nixpkgs.nixlore.dev>
References: <276505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276505#pullrequestreview-1795994414
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Cherry-picked to release-23.11 for testing, built `passthru.tests` (from #276144) (apart from vlc) on macos 12 x86_64, nixos x86_64. Built `pkgsMusl`, `pkgsStatic`, `pkgsCross.aarch64-multiplatform`, `pkgsi686Linux` variants happily.

Reviewed-by: risicle <risicle@users.noreply.github.com>
