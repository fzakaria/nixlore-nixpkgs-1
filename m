From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] torzu: unstable-2024-12-15 -> unstable-2025-02-22
Date: Thu, 20 Mar 2025 15:15:13 +0000
Message-ID: <391586.patch.461fbf8da1eb@nixpkgs.nixlore.dev>
In-Reply-To: <391586@nixpkgs.nixlore.dev>
References: <391586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391586/commits/461fbf8da1eb553d15af60c6262599c0ae410427
X-GitHub-Login: andrew-field
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b32927d4e5a9cf7075f9052b72ebfa19cb1d0c4d)
---
 pkgs/by-name/to/torzu/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/to/torzu/package.nix b/pkgs/by-name/to/torzu/package.nix
index 06cd23badc4e..850bedd66cce 100644
--- a/pkgs/by-name/to/torzu/package.nix
+++ b/pkgs/by-name/to/torzu/package.nix
@@ -83,12 +83,12 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "torzu";
-  version = "unstable-2024-12-15";
+  version = "unstable-2025-02-22";
 
   src = fetchgit {
-    url = "https://notabug.org/litucks/torzu";
-    rev = "02cfee3f184e6fdcc3b483ef399fb5d2bb1e8ec7";
-    hash = "sha256-hAWMFzTNJGFcrXov5LKMdW9YWhsu7wueATmiuS7EVkI=";
+    url = "https://git.ynh.ovh/liberodark/torzu.git";
+    rev = "eaa9c9e3a46eb5099193b11d620ddfe96b6aec83";
+    hash = "sha256-KxLRXM8Y+sIW5L9oYMSeK95HRb30zGRRSfil9DO+utU=";
     fetchSubmodules = true;
   };
 
