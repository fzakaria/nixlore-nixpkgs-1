From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expat: 2.6.2 -> 2.6.3
Date: Sun, 08 Sep 2024 23:25:16 +0000
Message-ID: <340259.c2336860546@nixpkgs.nixlore.dev>
In-Reply-To: <340259@nixpkgs.nixlore.dev>
References: <340259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340259#issuecomment-2336860546
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cherry-picked to staging-next for testing, built `passthru.tests` on macos 12 x86_64. Built `expat` including `pkgsStatic`, `pkgsMusl`, `pkgsCross.aarch64-multiplatform` and `pkgsi686Linux` variants, nixos x86_64.
