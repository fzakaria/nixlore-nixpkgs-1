From: "Jeremy Baxter" <jtbx@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ldc: 1.35.0 -> 1.36.0
Date: Mon, 08 Jan 2024 01:40:23 +0000
Message-ID: <279485.patch.e3878fa07b2e@nixpkgs.nixlore.dev>
In-Reply-To: <279485@nixpkgs.nixlore.dev>
References: <279485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279485/commits/e3878fa07b2e3edb6b1fe600db3b9bc3fdfc77f6
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ldc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/ldc/default.nix b/pkgs/development/compilers/ldc/default.nix
index 8624e64c658b..6b0761217703 100644
--- a/pkgs/development/compilers/ldc/default.nix
+++ b/pkgs/development/compilers/ldc/default.nix
@@ -1,4 +1,4 @@
 import ./generic.nix {
-  version = "1.35.0";
-  sha256 = "sha256-bilpk3BsdsCT5gkTmqCz+HBDVfoPN1b2dY141EIm36A=";
+  version = "1.36.0";
+  sha256 = "sha256-oAx5BzEjqIfBf0Rsd4KklVajUSo9Natna31Trhu41u8=";
 }
