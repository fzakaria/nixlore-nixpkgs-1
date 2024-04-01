From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.11] expat: apply patch for CVE-2023-52425
Date: Mon, 01 Apr 2024 21:48:15 +0000
Message-ID: <300500.r1972186379@nixpkgs.nixlore.dev>
In-Reply-To: <300500@nixpkgs.nixlore.dev>
References: <300500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300500#pullrequestreview-1972186379
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Patch checks out for me.

Built `expat.tests` on macos 12 x86_64 & nixos x86_64. Built `pkgsStatic`, `pkgsMusl`, `pkgsCross.aarch64-multiplatform`, `pkgsi686Linux` variants on nixos x86_64.

Reviewed-by: risicle <risicle@users.noreply.github.com>
