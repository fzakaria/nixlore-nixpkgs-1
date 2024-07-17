From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] klipper: 0.12.0-unstable-2024-07-05 -> 0.12.0-unstable-2024-08-03
Date: Wed, 17 Jul 2024 07:19:53 +0000
Message-ID: <327843.patch.bd126170bf24@nixpkgs.nixlore.dev>
In-Reply-To: <327843@nixpkgs.nixlore.dev>
References: <327843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327843/commits/bd126170bf245041bc4d6406dfbd30d4aa373b3c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/klipper/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/klipper/default.nix b/pkgs/servers/klipper/default.nix
index 78d78f03e417..e749500019ac 100644
--- a/pkgs/servers/klipper/default.nix
+++ b/pkgs/servers/klipper/default.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation rec {
   pname = "klipper";
-  version = "0.12.0-unstable-2024-07-05";
+  version = "0.12.0-unstable-2024-08-03";
 
   src = fetchFromGitHub {
     owner = "KevinOConnor";
     repo = "klipper";
-    rev = "00cb683def53be4b437bfb3e3a637d2d5879946c";
-    sha256 = "sha256-OtFUEhCZ8DrDfxKXYnLE/6/d2/4oyJYwSfKvsvbn/II=";
+    rev = "d7d9092a920b3bd2bede4b570c66ddaa52df3f19";
+    sha256 = "sha256-ZCrAy3Il8kCCBvEGF29Uoo/HpZRZE8CNUaveozYwA1c=";
   };
 
   sourceRoot = "${src.name}/klippy";
