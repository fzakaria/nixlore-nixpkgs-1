From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libresplit: 0-unstable-2025-04-05 -> 0-unstable-2025-10-02
Date: Tue, 17 Jun 2025 15:45:44 +0000
Message-ID: <417586.patch.aaa906ad18bb@nixpkgs.nixlore.dev>
In-Reply-To: <417586@nixpkgs.nixlore.dev>
References: <417586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417586/commits/aaa906ad18bb0a4b9f82f7cef2daa8290af3d080
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libresplit/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libresplit/package.nix b/pkgs/by-name/li/libresplit/package.nix
index 5eb9d2763e7d..c2bbfefda222 100644
--- a/pkgs/by-name/li/libresplit/package.nix
+++ b/pkgs/by-name/li/libresplit/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation {
   pname = "libresplit";
-  version = "0-unstable-2025-04-05";
+  version = "0-unstable-2025-10-02";
 
   src = fetchFromGitHub {
     owner = "wins1ey";
     repo = "LibreSplit";
-    rev = "2dd5dfc684b777b814b4cbd3ea7fee8028157cd5";
-    hash = "sha256-FHOX6trRjn+IoiVRdbV6mHUUAzxbRLDWluxGM1GxFVk=";
+    rev = "0cb1b5d3eff0245fda17f734388eee609b9a4416";
+    hash = "sha256-3DK+6pK0jSxy5s80u4lweMyiywknJPEG4rovhOPG4go=";
   };
 
   nativeBuildInputs = [
