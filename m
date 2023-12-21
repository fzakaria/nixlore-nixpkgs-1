From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-23.11] libssh: 0.10.5 -> 0.10.6
Date: Thu, 21 Dec 2023 00:16:39 +0000
Message-ID: <275604.r1791934205@nixpkgs.nixlore.dev>
In-Reply-To: <275604@nixpkgs.nixlore.dev>
References: <275604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275604#pullrequestreview-1791934205
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Cherry-picked to release-23.11 for testing, built `passthru.tests` on macos 12 x86_64 & nixos x86_64. Built `pkgsMusl`, `pkgsStatic`, `pkgsCross.aarch64-multiplatform`, `pkgsi686Linux` variants.

Reviewed-by: risicle <risicle@users.noreply.github.com>
