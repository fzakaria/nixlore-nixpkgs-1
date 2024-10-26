From: "Silvan Mosberger" <nca@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/OWNERS: Remove removed path
Date: Sat, 26 Oct 2024 15:45:14 +0000
Message-ID: <351472.patch.9c45f8317492@nixpkgs.nixlore.dev>
In-Reply-To: <351472@nixpkgs.nixlore.dev>
References: <351472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351472/commits/9c45f8317492c5a2e74f0c2ce82c0e3ea454c8be
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was removed in 7e73ead5d0ab1fce66c3122c5e8b9c5bc5bb608a, but only
started failing once it actually started getting checked with https://github.com/NixOS/nixpkgs/pull/348642
---
 ci/OWNERS | 1 -
 1 file changed, 1 deletion(-)

diff --git a/ci/OWNERS b/ci/OWNERS
index ad39700dde7c..b90b8b7699b3 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -367,4 +367,3 @@ nixos/tests/lxd/                        @adamcstephens
 pkgs/by-name/in/incus/                  @adamcstephens
 pkgs/by-name/lx/lxc*                    @adamcstephens
 pkgs/by-name/lx/lxd*                    @adamcstephens
-pkgs/os-specific/linux/lxc/             @adamcstephens
