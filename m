From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.postgis: fix cross-compilation
Date: Fri, 18 Jul 2025 17:20:42 +0000
Message-ID: <424800.c3090150379@nixpkgs.nixlore.dev>
In-Reply-To: <424800@nixpkgs.nixlore.dev>
References: <424800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424800#issuecomment-3090150379
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> how did you build it? this should fix: nix build .#pkgsCross.riscv64.postgis

I mean the same error for other platforms `pkgsCross.aarch64-multiplatform.postgis`.
