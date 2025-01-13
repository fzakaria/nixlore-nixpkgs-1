From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] drawterm: 0-unstable-2024-10-04 -> 0-unstable-2025-01-13
Date: Mon, 13 Jan 2025 06:09:33 +0000
Message-ID: <373371.patch.920dc0000371@nixpkgs.nixlore.dev>
In-Reply-To: <373371@nixpkgs.nixlore.dev>
References: <373371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373371/commits/920dc0000371b9112aaee1895da7179aa75bd616
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/drawterm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/admin/drawterm/default.nix b/pkgs/tools/admin/drawterm/default.nix
index 0ea9ab1a1b75..e0a648a62b50 100644
--- a/pkgs/tools/admin/drawterm/default.nix
+++ b/pkgs/tools/admin/drawterm/default.nix
@@ -20,13 +20,13 @@
 
 stdenv.mkDerivation {
   pname = "drawterm";
-  version = "0-unstable-2024-10-04";
+  version = "0-unstable-2025-01-13";
 
   src = fetchFrom9Front {
     owner = "plan9front";
     repo = "drawterm";
-    rev = "d7620e8d528a87a3d6cf7285a839d52d4f705771";
-    hash = "sha256-v84kvlLKUGR6SY+DPD9fVUivkE56txrMU0dlph2c7bM=";
+    rev = "daf2ab4550e555cdb6c58f2a9e647c2259a634de";
+    hash = "sha256-JUjF6JIoGrBZt9a2j1T8ATxs9VGuNR2DU0o00fu5ueY=";
   };
 
   enableParallelBuilding = true;
