From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport staging-23.11] libsass: add patch for CVE-2022-26592, CVE-2022-43357 & CVE-2022-43358
Date: Wed, 20 Dec 2023 22:59:49 +0000
Message-ID: <275599.r1791785087@nixpkgs.nixlore.dev>
In-Reply-To: <275599@nixpkgs.nixlore.dev>
References: <275599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275599#pullrequestreview-1791785087
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Cherry-picked to release-23.11 for testing, built `passthru.tests` on macos 12 x86_64 & nixos x86_64. Built `pkgsStatic`, `pkgsMusl`, `pkgsCross.aarch64-multiplatform`, `pkgsi686Linux` variants happily.

Reviewed-by: risicle <risicle@users.noreply.github.com>
