From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] drawterm: unstable-2024-02-18 -> unstable-2024-03-11
Date: Tue, 12 Mar 2024 07:52:32 +0000
Message-ID: <295244.patch.e0e0e9c0cfa2@nixpkgs.nixlore.dev>
In-Reply-To: <295244@nixpkgs.nixlore.dev>
References: <295244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295244/commits/e0e0e9c0cfa22c3656e47e46a550d2d1a3019e00
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/drawterm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/admin/drawterm/default.nix b/pkgs/tools/admin/drawterm/default.nix
index 3e4c15faf14b..58f04ff7f710 100644
--- a/pkgs/tools/admin/drawterm/default.nix
+++ b/pkgs/tools/admin/drawterm/default.nix
@@ -19,13 +19,13 @@
 
 stdenv.mkDerivation {
   pname = "drawterm";
-  version = "unstable-2024-02-18";
+  version = "unstable-2024-03-11";
 
   src = fetchFrom9Front {
     owner = "plan9front";
     repo = "drawterm";
-    rev = "bcf1eb425dd4c90a3bfcd004f6aee3854259da78";
-    hash = "sha256-aUQ6ay2ky9NzVUZvWyHc/GqPlCdhGpXTY8GGytJSC6g=";
+    rev = "c371fd5f4d42288acf734fcf7474b6a916ac4cf6";
+    hash = "sha256-tUgzBB4zmHtvFaVha91YP0Os707pRpOyA0Q9Dc4x4qg=";
   };
 
   enableParallelBuilding = true;
