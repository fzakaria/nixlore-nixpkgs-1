From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nitter: 0-unstable-2025-04-15 -> 0-unstable-2025-05-01
Date: Sun, 04 May 2025 20:41:11 +0000
Message-ID: <404204.patch.d902a1624758@nixpkgs.nixlore.dev>
In-Reply-To: <404204@nixpkgs.nixlore.dev>
References: <404204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404204/commits/d902a16247587e85e46ea00df04ebda245ea7e34
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nitter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/nitter/package.nix b/pkgs/by-name/ni/nitter/package.nix
index 4bb3eb86d7ea..b5ca7d99096e 100644
--- a/pkgs/by-name/ni/nitter/package.nix
+++ b/pkgs/by-name/ni/nitter/package.nix
@@ -10,13 +10,13 @@
 buildNimPackage (
   finalAttrs: prevAttrs: {
     pname = "nitter";
-    version = "0-unstable-2025-04-15";
+    version = "0-unstable-2025-05-01";
 
     src = fetchFromGitHub {
       owner = "zedeus";
       repo = "nitter";
-      rev = "94c83f38114abaef10c36903fbcd59d78db7a578";
-      hash = "sha256-J5w16EpQf98fozSfci7xua9AeULB0JZNbOsCzMGrnJg=";
+      rev = "e40c61a6ae76431c570951cc4925f38523b00a82";
+      hash = "sha256-YOwoN3sC5g9oV1gbIu2TQE4SCAoNDONvEQy9xvzKD/c=";
     };
 
     lockFile = ./lock.json;
