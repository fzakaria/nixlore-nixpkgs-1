From: "linsui" <linsui@inbox.lv>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fractal: 4.4.2 -> 5
Date: Tue, 28 Nov 2023 10:09:47 +0000
Message-ID: <270599.patch.a549a407cd48@nixpkgs.nixlore.dev>
In-Reply-To: <270599@nixpkgs.nixlore.dev>
References: <270599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270599/commits/a549a407cd48cdf1d139e396e8726bcf2cf7364f
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit aa9baf42061019f285f964a58e93087f465f3908)
---
 .../fractal-next/Cargo.lock                   | 5773 --------------
 .../fractal-next/default.nix                  |   86 -
 .../instant-messengers/fractal/Cargo.lock     | 7024 ++++++++++++-----
 .../instant-messengers/fractal/default.nix    |   84 +-
 pkgs/top-level/aliases.nix                    |    1 +
 pkgs/top-level/all-packages.nix               |    4 -
 6 files changed, 5249 insertions(+), 7723 deletions(-)
 delete mode 100644 pkgs/applications/networking/instant-messengers/fractal-next/Cargo.lock
 delete mode 100644 pkgs/applications/networking/instant-messengers/fractal-next/default.nix

[nixlore: this patch is 367482 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/networking/instant-messengers/fractal-next/Cargo.lock b/pkgs/applications/networking/instant-messengers/fractal-next/Cargo.lock
diff --git a/pkgs/applications/networking/instant-messengers/fractal-next/default.nix b/pkgs/applications/networking/instant-messengers/fractal-next/default.nix
diff --git a/pkgs/applications/networking/instant-messengers/fractal/Cargo.lock b/pkgs/applications/networking/instant-messengers/fractal/Cargo.lock
diff --git a/pkgs/applications/networking/instant-messengers/fractal/default.nix b/pkgs/applications/networking/instant-messengers/fractal/default.nix
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/a549a407cd48cdf1d139e396e8726bcf2cf7364f.patch
