From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-23.05] libde265: 1.0.14 -> 1.0.15
Date: Mon, 25 Dec 2023 23:56:01 +0000
Message-ID: <276798.r1795965535@nixpkgs.nixlore.dev>
In-Reply-To: <276798@nixpkgs.nixlore.dev>
References: <276798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276798#pullrequestreview-1795965535
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Cherry-picked to release-23.05 for testing. Built `passthru.tests` on macos 12 x86_64 & nixos x86_64. Built `pkgsStatic.tests.test-corpus-decode`, `pkgsi686Linux.tests.test-corpus-decode`, `pkgsLLVM.tests.test-corpus-decode`. Built `tests.test-corpus-decode`, aarch64-linux.

Reviewed-by: risicle <risicle@users.noreply.github.com>
