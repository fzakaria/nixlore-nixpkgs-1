From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xrsh: 0-unstable-2025-02-28 -> 0-unstable-2025-03-28
Date: Sun, 30 Mar 2025 01:55:09 +0000
Message-ID: <394502.patch.a180d093b037@nixpkgs.nixlore.dev>
In-Reply-To: <394502@nixpkgs.nixlore.dev>
References: <394502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394502/commits/a180d093b0378ddd869683f94fcb0b166e5e69e3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xr/xrsh/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xr/xrsh/package.nix b/pkgs/by-name/xr/xrsh/package.nix
index 35c75d034557..37c68a6812f6 100644
--- a/pkgs/by-name/xr/xrsh/package.nix
+++ b/pkgs/by-name/xr/xrsh/package.nix
@@ -10,15 +10,15 @@
 
 stdenv.mkDerivation {
   pname = "xrsh";
-  version = "0-unstable-2025-02-28";
+  version = "0-unstable-2025-03-28";
 
   src = fetchFromGitea {
     fetchSubmodules = true;
     domain = "codeberg.org";
     owner = "xrsh";
     repo = "xrsh";
-    rev = "5d6e9f4615e57f01ba0859000d90f4f162a06653";
-    hash = "sha256-9I6c1GkO7XQZ242ZBCxPiPxkZaYYi/UDLoUvS6nE+M0=";
+    rev = "6eb4feb04ddd4aa96319340921d12b9fdd1bbe59";
+    hash = "sha256-EPrp9tsBDo7A4Si0wV8cup3zOBeMG3em1ePSZwjXUcI=";
   };
 
   dontBuild = true;
