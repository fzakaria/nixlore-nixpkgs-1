From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] klipper: 0.12.0-unstable-2024-08-03 -> 0.12.0-unstable-2024-08-14
Date: Thu, 15 Aug 2024 04:28:47 +0000
Message-ID: <334774.patch.6ddeb4fca5e5@nixpkgs.nixlore.dev>
In-Reply-To: <334774@nixpkgs.nixlore.dev>
References: <334774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334774/commits/6ddeb4fca5e571c2b286b9347e2924e156894cf0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/klipper/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/klipper/default.nix b/pkgs/servers/klipper/default.nix
index 65f018e0b0d4..5bca109ec16c 100644
--- a/pkgs/servers/klipper/default.nix
+++ b/pkgs/servers/klipper/default.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation rec {
   pname = "klipper";
-  version = "0.12.0-unstable-2024-08-03";
+  version = "0.12.0-unstable-2024-08-14";
 
   src = fetchFromGitHub {
     owner = "KevinOConnor";
     repo = "klipper";
-    rev = "d7d9092a920b3bd2bede4b570c66ddaa52df3f19";
-    sha256 = "sha256-ZCrAy3Il8kCCBvEGF29Uoo/HpZRZE8CNUaveozYwA1c=";
+    rev = "d81eb557d7f2aad5e22e3633fbcd53a4d60ac5d1";
+    sha256 = "sha256-O6W2xiG5rZzD/40ytIFo4HovKq0ml0oCV6amcAQhoUs=";
   };
 
   sourceRoot = "${src.name}/klippy";
