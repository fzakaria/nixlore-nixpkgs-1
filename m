From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nitter: 0-unstable-2025-04-05 -> 0-unstable-2025-04-15
Date: Wed, 16 Apr 2025 16:16:29 +0000
Message-ID: <399256.patch.7e4535366b91@nixpkgs.nixlore.dev>
In-Reply-To: <399256@nixpkgs.nixlore.dev>
References: <399256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399256/commits/7e4535366b918622281319f1b151144617fae67b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nitter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/nitter/package.nix b/pkgs/by-name/ni/nitter/package.nix
index bdd7d3293f82..4bb3eb86d7ea 100644
--- a/pkgs/by-name/ni/nitter/package.nix
+++ b/pkgs/by-name/ni/nitter/package.nix
@@ -10,13 +10,13 @@
 buildNimPackage (
   finalAttrs: prevAttrs: {
     pname = "nitter";
-    version = "0-unstable-2025-04-05";
+    version = "0-unstable-2025-04-15";
 
     src = fetchFromGitHub {
       owner = "zedeus";
       repo = "nitter";
-      rev = "83b0f8b55ae7bfb8a19a0bf14de52f30d06b8db6";
-      hash = "sha256-2QIcAhzYrIo1q80959980H+hzLYtPHAOy0+CItDZ1d4=";
+      rev = "94c83f38114abaef10c36903fbcd59d78db7a578";
+      hash = "sha256-J5w16EpQf98fozSfci7xua9AeULB0JZNbOsCzMGrnJg=";
     };
 
     lockFile = ./lock.json;
