From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/man-db:_fix_cross=E2=80=90compilation?=
Date: Mon, 09 Jun 2025 06:07:43 +0000
Message-ID: <415044.c2954747923@nixpkgs.nixlore.dev>
In-Reply-To: <415044@nixpkgs.nixlore.dev>
References: <415044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415044#issuecomment-2954747923
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can actually choose the right package though, but `pkgs != splicedPackages` is a pity:

```
pkgsCross.aarch64-multiplatform.__splicedPackages.man-db.__spliced.buildBuild
```
