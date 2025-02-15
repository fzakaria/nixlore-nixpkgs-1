From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zkar: 1.5.0 -> 1.5.1
Date: Sat, 15 Feb 2025 15:38:29 +0000
Message-ID: <382343.patch.551454fd675c@nixpkgs.nixlore.dev>
In-Reply-To: <382343@nixpkgs.nixlore.dev>
References: <382343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382343/commits/551454fd675c76455cbfb10a0b5ae0e414239d2d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zk/zkar/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zk/zkar/package.nix b/pkgs/by-name/zk/zkar/package.nix
index 0642a4e938dc..c541c980dc4a 100644
--- a/pkgs/by-name/zk/zkar/package.nix
+++ b/pkgs/by-name/zk/zkar/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule rec {
   pname = "zkar";
-  version = "1.5.0";
+  version = "1.5.1";
 
   src = fetchFromGitHub {
     owner = "phith0n";
     repo = "zkar";
     tag = "v${version}";
-    hash = "sha256-F4bGGOZ6ftaSDbsPh3ML9qJoXmdSD6TGc7mt4HOuPkU=";
+    hash = "sha256-xnj3GOZoLPE/kyGgi5i2o61P7Snt0L0JRGHLGNQDLRI=";
   };
 
   vendorHash = "sha256-Eyi22d6RkIsg6S5pHXOqn6kULQ/mLeoaxSxxJJkMgIQ=";
