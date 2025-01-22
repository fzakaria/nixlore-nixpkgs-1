From: "simon-bueler" <simon.bueeler@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] updates electron version of feishin to 33
Date: Wed, 22 Jan 2025 16:43:14 +0000
Message-ID: <375870.patch.7d10f0cc958f@nixpkgs.nixlore.dev>
In-Reply-To: <375870@nixpkgs.nixlore.dev>
References: <375870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375870/commits/7d10f0cc958fdbf618fe14b596c07a67a56d8f30
X-GitHub-Login: simon-bueler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/feishin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fe/feishin/package.nix b/pkgs/by-name/fe/feishin/package.nix
index dd6cd95f1837..bbf8f7cad2cb 100644
--- a/pkgs/by-name/fe/feishin/package.nix
+++ b/pkgs/by-name/fe/feishin/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   buildNpmPackage,
   fetchFromGitHub,
-  electron_31,
+  electron_33,
   darwin,
   copyDesktopItems,
   makeDesktopItem,
@@ -20,7 +20,7 @@ let
     hash = "sha256-UpNtRZhAqRq/sRVkgg/RbLUWNXvHkAyGhu29zWE6Lk0=";
   };
 
-  electron = electron_31;
+  electron = electron_33;
 in
 buildNpmPackage {
   inherit pname version;
