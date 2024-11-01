From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: do not allow version skew when cross-building gcc
Date: Fri, 01 Nov 2024 09:58:13 +0000
Message-ID: <352821.c2451619598@nixpkgs.nixlore.dev>
In-Reply-To: <352821@nixpkgs.nixlore.dev>
References: <352821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352821#issuecomment-2451619598
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested builds successfully on:
- pkgsCross.riscv64.gcc
- pkgsCross.riscv64.gcc14
- pkgs.pkgsCross.aarch64-multiplatform.gcc9
