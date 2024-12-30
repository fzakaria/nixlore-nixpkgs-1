From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moonraker: 0.9.3-unstable-2024-11-17 -> 0.9.3-unstable-2025-02-03
Date: Mon, 30 Dec 2024 14:18:40 +0000
Message-ID: <369409.patch.a4e6a5f6dd2f@nixpkgs.nixlore.dev>
In-Reply-To: <369409@nixpkgs.nixlore.dev>
References: <369409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369409/commits/a4e6a5f6dd2ff29886922306b6022a1b2d34f5ee
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/moonraker/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/moonraker/package.nix b/pkgs/by-name/mo/moonraker/package.nix
index 7e4f3bd45acb..6f1579532d79 100644
--- a/pkgs/by-name/mo/moonraker/package.nix
+++ b/pkgs/by-name/mo/moonraker/package.nix
@@ -35,13 +35,13 @@ let
 in
 stdenvNoCC.mkDerivation rec {
   pname = "moonraker";
-  version = "0.9.3-unstable-2024-11-17";
+  version = "0.9.3-unstable-2025-02-03";
 
   src = fetchFromGitHub {
     owner = "Arksine";
     repo = "moonraker";
-    rev = "ccfe32f2368a5ff6c2497478319909daeeeb8edf";
-    sha256 = "sha256-aCYE3EmflMRIHnGnkZ/0+zScVA5liHSbavScQ7XRf/4=";
+    rev = "f3b0afd57491478b259f1d1b3809b4fb71fdc226";
+    sha256 = "sha256-JSj4GjyyXiasfYZJ1O5lWKqdNch9RKBiQ0K2SGMHlBA=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
