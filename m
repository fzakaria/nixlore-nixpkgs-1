From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] klipper: 0.12.0-unstable-2024-08-14 -> 0.12.0-unstable-2024-09-01
Date: Thu, 22 Aug 2024 23:32:54 +0000
Message-ID: <336648.patch.c576adae7b7d@nixpkgs.nixlore.dev>
In-Reply-To: <336648@nixpkgs.nixlore.dev>
References: <336648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336648/commits/c576adae7b7d4f02fd58c6c39ca26a8fcc19d5ac
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/klipper/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/klipper/default.nix b/pkgs/servers/klipper/default.nix
index 5bca109ec16c..d2a772a17530 100644
--- a/pkgs/servers/klipper/default.nix
+++ b/pkgs/servers/klipper/default.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation rec {
   pname = "klipper";
-  version = "0.12.0-unstable-2024-08-14";
+  version = "0.12.0-unstable-2024-09-01";
 
   src = fetchFromGitHub {
     owner = "KevinOConnor";
     repo = "klipper";
-    rev = "d81eb557d7f2aad5e22e3633fbcd53a4d60ac5d1";
-    sha256 = "sha256-O6W2xiG5rZzD/40ytIFo4HovKq0ml0oCV6amcAQhoUs=";
+    rev = "08a1c9f12760ee6d89db2b82e76c7d93453212db";
+    sha256 = "sha256-bVHSiWqswum4ykVpPTt11wJSGnSjJnMT8OUvbYGFopY=";
   };
 
   sourceRoot = "${src.name}/klippy";
