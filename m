From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openexr_3: 3.2.4 -> 3.3.3
Date: Fri, 01 Nov 2024 10:10:50 +0000
Message-ID: <352826.patch.9ebfe2b9ac46@nixpkgs.nixlore.dev>
In-Reply-To: <352826@nixpkgs.nixlore.dev>
References: <352826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352826/commits/9ebfe2b9ac4684e575ab8f678fec6ff4f27e5918
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/openexr/3.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/openexr/3.nix b/pkgs/development/libraries/openexr/3.nix
index 65666cd7d6f2..5935bcf65344 100644
--- a/pkgs/development/libraries/openexr/3.nix
+++ b/pkgs/development/libraries/openexr/3.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation rec {
   pname = "openexr";
-  version = "3.2.4";
+  version = "3.3.3";
 
   src = fetchFromGitHub {
     owner = "AcademySoftwareFoundation";
     repo = "openexr";
     rev = "v${version}";
-    hash = "sha256-mVUxxYe6teiJ18PQ9703/kjBpJ9+a7vcDme+NwtQQQM=";
+    hash = "sha256-DIfVsQPsFGRQISWmh3hrtkSxNFKazo17H2Y3o2AlKOQ=";
   };
 
   outputs = [ "bin" "dev" "out" "doc" ];
