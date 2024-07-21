From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] wolfssl: 5.7.0 -> 5.7.2
Date: Sun, 21 Jul 2024 10:27:09 +0000
Message-ID: <328046.c2241558472@nixpkgs.nixlore.dev>
In-Reply-To: <328046@nixpkgs.nixlore.dev>
References: <328046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328046#issuecomment-2241558472
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review` reveals no new failures, macos 12 x86_64 & nixos x86_64. Built `pkgsStatic`, `pkgsCross.aarch64-multiplatform`, `pkgsi686Linux` variants. Built on aarch64-linux.

I'm not overjoyed at the number of "features and enhancements" included in this bump, but some of the PRs for the CVEs are pretty big.
