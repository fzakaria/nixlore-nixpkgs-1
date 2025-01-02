From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bloat: 0-unstable-2024-10-28 -> 0-unstable-2024-12-27
Date: Thu, 02 Jan 2025 17:18:25 +0000
Message-ID: <370306.patch.ba07facd9573@nixpkgs.nixlore.dev>
In-Reply-To: <370306@nixpkgs.nixlore.dev>
References: <370306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370306/commits/ba07facd95733986143303ea2bd74d4d78ba0ac6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a00976b3883b7e8627a10d45e3c1f8969ec3b148)
---
 pkgs/by-name/bl/bloat/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bl/bloat/package.nix b/pkgs/by-name/bl/bloat/package.nix
index bfb5b1f13395..e2efe3f83307 100644
--- a/pkgs/by-name/bl/bloat/package.nix
+++ b/pkgs/by-name/bl/bloat/package.nix
@@ -7,12 +7,12 @@
 
 buildGoModule {
   pname = "bloat";
-  version = "0-unstable-2024-10-28";
+  version = "0-unstable-2024-12-27";
 
   src = fetchgit {
     url = "git://git.freesoftwareextremist.com/bloat";
-    rev = "68d7acc2f7266c47001445229ff235546c8c71b4";
-    hash = "sha256-VLyL1tnb3/qsDFp8s84XTj1Ohl/ajD+tn7V8iBp3ppY=";
+    rev = "d171b6c2d50500cdfd2f3308bf82a5f79e22cd8b";
+    hash = "sha256-a9nL6NvZLQZLOuoqdDbZTH9dVtQ6guKopkAHughINcg=";
   };
 
   vendorHash = null;
