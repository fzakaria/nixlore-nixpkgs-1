From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-23.11] libde265: 1.0.14 -> 1.0.15
Date: Tue, 26 Dec 2023 01:55:51 +0000
Message-ID: <276799.r1795992219@nixpkgs.nixlore.dev>
In-Reply-To: <276799@nixpkgs.nixlore.dev>
References: <276799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276799#pullrequestreview-1795992219
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Cherry-picked to release-23.05 for testing. Built `passthru.tests` on macos 12 x86_64 & nixos x86_64. Built `pkgsStatic.tests.test-corpus-decode`, `pkgsi686Linux.tests.test-corpus-decode`, `pkgsLLVM.tests.test-corpus-decode`. Built `tests.test-corpus-decode`, aarch64-linux.

Reviewed-by: risicle <risicle@users.noreply.github.com>
