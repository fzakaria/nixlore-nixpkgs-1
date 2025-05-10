From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] antimatter-dimensions: 0-unstable-2024-10-16 -> 0-unstable-2025-05-08
Date: Sat, 10 May 2025 09:07:45 +0000
Message-ID: <405840.patch.b93976ee6df2@nixpkgs.nixlore.dev>
In-Reply-To: <405840@nixpkgs.nixlore.dev>
References: <405840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405840/commits/b93976ee6df2bcc70a71ecf7318a7bbf9fb95334
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/antimatter-dimensions/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/antimatter-dimensions/package.nix b/pkgs/by-name/an/antimatter-dimensions/package.nix
index 9e40ab88bf29..2a70d2d9722c 100644
--- a/pkgs/by-name/an/antimatter-dimensions/package.nix
+++ b/pkgs/by-name/an/antimatter-dimensions/package.nix
@@ -19,12 +19,12 @@ let
 in
 buildNpmPackage rec {
   pname = "antimatter-dimensions";
-  version = "0-unstable-2024-10-16";
+  version = "0-unstable-2025-05-08";
   src = fetchFromGitHub {
     owner = "IvarK";
     repo = "AntimatterDimensionsSourceCode";
-    rev = "b813542c2f77501d0b8d07ae8b0044df2a994e86";
-    hash = "sha256-1uZeY0Lgqbo9X9xbXed0aYy8mNApMBXJRlaoliZb/mA=";
+    rev = "7b29fa1c0771b93a8bf8198ca04886167ecffc0b";
+    hash = "sha256-z7dVToxu8qWCPajf0vKprXF4zSBCRDquBgjf55ZPgyE=";
   };
   nativeBuildInputs = [
     copyDesktopItems
