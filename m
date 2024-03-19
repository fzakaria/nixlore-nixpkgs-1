From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] drawterm: unstable-2024-02-18 -> unstable-2024-03-17
Date: Tue, 19 Mar 2024 15:31:48 +0000
Message-ID: <297204.patch.4f2ee86dd718@nixpkgs.nixlore.dev>
In-Reply-To: <297204@nixpkgs.nixlore.dev>
References: <297204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297204/commits/4f2ee86dd718cf96775278f4b9af01c024a3d365
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/drawterm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/admin/drawterm/default.nix b/pkgs/tools/admin/drawterm/default.nix
index 3e4c15faf14b..c60ec2a4eae4 100644
--- a/pkgs/tools/admin/drawterm/default.nix
+++ b/pkgs/tools/admin/drawterm/default.nix
@@ -19,13 +19,13 @@
 
 stdenv.mkDerivation {
   pname = "drawterm";
-  version = "unstable-2024-02-18";
+  version = "unstable-2024-03-17";
 
   src = fetchFrom9Front {
     owner = "plan9front";
     repo = "drawterm";
-    rev = "bcf1eb425dd4c90a3bfcd004f6aee3854259da78";
-    hash = "sha256-aUQ6ay2ky9NzVUZvWyHc/GqPlCdhGpXTY8GGytJSC6g=";
+    rev = "162013b02e76608b9d5cd7f1d2db280e970c27ad";
+    hash = "sha256-gNIdYCQqIPUbpTnJbIc4qEL/2Zcb8a6OZy8W720QCho=";
   };
 
   enableParallelBuilding = true;
