From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgsite: 0-unstable-2025-06-11 -> 0-unstable-2025-06-24
Date: Fri, 27 Jun 2025 17:12:57 +0000
Message-ID: <420582.patch.d782b512a372@nixpkgs.nixlore.dev>
In-Reply-To: <420582@nixpkgs.nixlore.dev>
References: <420582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420582/commits/d782b512a3728b2593d46061010c0fed18c885d6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pk/pkgsite/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pk/pkgsite/package.nix b/pkgs/by-name/pk/pkgsite/package.nix
index f1cd15b9e76a..8f4097cbb3e7 100644
--- a/pkgs/by-name/pk/pkgsite/package.nix
+++ b/pkgs/by-name/pk/pkgsite/package.nix
@@ -7,12 +7,12 @@
 
 buildGoModule {
   pname = "pkgsite";
-  version = "0-unstable-2025-06-11";
+  version = "0-unstable-2025-06-24";
 
   src = fetchFromGitHub {
     owner = "golang";
     repo = "pkgsite";
-    rev = "041c7c0b878cb88962867185208d4d2ec79de7d0";
+    rev = "ae590d8f0828128c9ff20b8ed794e7cf3ff86a7c";
     hash = "sha256-dyBOdUwod03c8eU1qfJecSDyKzol//yFpANCOihiseo=";
   };
 
