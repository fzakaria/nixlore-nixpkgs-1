From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: 9.18.25 -> 9.18.26
Date: Sun, 21 Apr 2024 16:02:53 +0000
Message-ID: <305144.r2013472438@nixpkgs.nixlore.dev>
In-Reply-To: <305144@nixpkgs.nixlore.dev>
References: <305144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305144#pullrequestreview-2013472438
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nixpkgs-review` happy, macos 12 x86_64 & nixos x86_64 (with `doCheck` enabled too). `passthru.tests` pass, nixos x86_64. Built `pkgsMusl`, `pkgsCross.aarch64-multiplatform`, `pkgsi686Linux` (all with checks enabled) too

See also #305771

Reviewed-by: risicle <risicle@users.noreply.github.com>
