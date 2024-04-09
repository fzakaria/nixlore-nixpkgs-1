From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openblas: 0.3.26 -> 0.3.27
Date: Tue, 09 Apr 2024 23:29:27 +0000
Message-ID: <301733.c2046195818@nixpkgs.nixlore.dev>
In-Reply-To: <301733@nixpkgs.nixlore.dev>
References: <301733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301733#issuecomment-2046195818
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But cherry-picked to staging-next, managed to build `passthru.tests` on macos 12 x86_64 & nixos x86_64 with no new failures. Built `pkgsMusl`, `pkgsCross.aarch64-multiplatform`, `pkgsi686Linux` variants successfully.
