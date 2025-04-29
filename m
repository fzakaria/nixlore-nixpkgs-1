From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quilt: 0.68 -> 0.69
Date: Tue, 29 Apr 2025 01:36:34 +0000
Message-ID: <402702.patch.83160ab759a8@nixpkgs.nixlore.dev>
In-Reply-To: <402702@nixpkgs.nixlore.dev>
References: <402702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402702/commits/83160ab759a8b4acf1cd672cc11c6d6249a3ebb8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quilt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qu/quilt/package.nix b/pkgs/by-name/qu/quilt/package.nix
index 5f2e634e927f..ae47ede35406 100644
--- a/pkgs/by-name/qu/quilt/package.nix
+++ b/pkgs/by-name/qu/quilt/package.nix
@@ -19,11 +19,11 @@
 stdenv.mkDerivation rec {
 
   pname = "quilt";
-  version = "0.68";
+  version = "0.69";
 
   src = fetchurl {
     url = "mirror://savannah/${pname}/${pname}-${version}.tar.gz";
-    sha256 = "sha256-/owJ3gPBBuhbNzfI8DreFHyVa3ntevSFocijhY2zhCY=";
+    sha256 = "sha256-VV3f/eIto8htHK9anB+4oVKsK4RzBDe9OcwIhJyfSFI=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
