From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chawan: 0-unstable-2025-01-06 -> 0-unstable-2025-03-27
Date: Fri, 28 Mar 2025 06:00:42 +0000
Message-ID: <393901.patch.034f2b8501d6@nixpkgs.nixlore.dev>
In-Reply-To: <393901@nixpkgs.nixlore.dev>
References: <393901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393901/commits/034f2b8501d6d90c085ca70fb1206b366586f754
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also removed unused submodules to fix build.

https://git.sr.ht/~bptato/chawan/commit/cb1ec272443328c80d9e4bfb17f4853ff2745b16
https://git.sr.ht/~bptato/chawan/commit/4a1ca9038d05e2487d5d960c9a2642c2621b954d
---
 pkgs/by-name/ch/chawan/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ch/chawan/package.nix b/pkgs/by-name/ch/chawan/package.nix
index 6463f47f429a..c9362bba70ec 100644
--- a/pkgs/by-name/ch/chawan/package.nix
+++ b/pkgs/by-name/ch/chawan/package.nix
@@ -16,14 +16,13 @@
 
 stdenv.mkDerivation {
   pname = "chawan";
-  version = "0-unstable-2025-01-06";
+  version = "0-unstable-2025-03-27";
 
   src = fetchFromSourcehut {
     owner = "~bptato";
     repo = "chawan";
-    rev = "30a933adb2bade2ceee08a9b36371cecf554d648";
-    hash = "sha256-EepSEN66GTdWfCSiR/p69pN5bvTEiUFOMErCxedrq+g=";
-    fetchSubmodules = true;
+    rev = "b2d954b96f227597b62cfae1ac64785bd8f0fb37";
+    hash = "sha256-1kxqzzEMGDFNk25mQX8p7TuADuTMIz+hHZ7p+i7m494=";
   };
 
   patches = [ ./mancha-augment-path.diff ];
