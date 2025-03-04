From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inform6: 6.42-r6 -> 6.42-r7
Date: Tue, 04 Mar 2025 12:42:52 +0000
Message-ID: <387002.patch.158cc87cf393@nixpkgs.nixlore.dev>
In-Reply-To: <387002@nixpkgs.nixlore.dev>
References: <387002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387002/commits/158cc87cf39301129e0e558d636cb7611eac4454
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/inform6/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/inform6/default.nix b/pkgs/development/compilers/inform6/default.nix
index 49c7d2b49e4b..c6343550b04d 100644
--- a/pkgs/development/compilers/inform6/default.nix
+++ b/pkgs/development/compilers/inform6/default.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation rec {
   pname = "inform6";
-  version = "6.42-r6";
+  version = "6.42-r7";
 
   src = fetchurl {
     url = "https://ifarchive.org/if-archive/infocom/compilers/inform6/source/inform-${version}.tar.gz";
-    sha256 = "sha256-SVsIhvlWVK0UWgyL85YuueE92CQ9RAgaUBruIOzGoww=";
+    sha256 = "sha256-Y7EmbOQ9s4kigVJfUWmdiV7wdkCE6HrWT4f3cgvQuzg=";
   };
 
   buildInputs = [ perl ];
