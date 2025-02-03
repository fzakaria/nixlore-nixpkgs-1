From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] attic-client: 0-unstable-2024-11-10 -> 0-unstable-2025-02-02
Date: Mon, 03 Feb 2025 07:51:50 +0000
Message-ID: <379045.patch.c441695298ce@nixpkgs.nixlore.dev>
In-Reply-To: <379045@nixpkgs.nixlore.dev>
References: <379045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379045/commits/c441695298cedde77455032c74486f4c3aa3f258
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/attic-client/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/at/attic-client/package.nix b/pkgs/by-name/at/attic-client/package.nix
index 6ea6a89710be..d1b766820ff8 100644
--- a/pkgs/by-name/at/attic-client/package.nix
+++ b/pkgs/by-name/at/attic-client/package.nix
@@ -13,13 +13,13 @@
 }:
 rustPlatform.buildRustPackage {
   pname = "attic";
-  version = "0-unstable-2024-11-10";
+  version = "0-unstable-2025-02-02";
 
   src = fetchFromGitHub {
     owner = "zhaofengli";
     repo = "attic";
-    rev = "47752427561f1c34debb16728a210d378f0ece36";
-    hash = "sha256-6KMC/NH/VWP5Eb+hA56hz0urel3jP6Y6cF2PX6xaTkk=";
+    rev = "ff8a897d1f4408ebbf4d45fa9049c06b3e1e3f4e";
+    hash = "sha256-hPYEJ4juK3ph7kbjbvv7PlU1D9pAkkhl+pwx8fZY53U=";
   };
 
   nativeBuildInputs = [
