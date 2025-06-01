From: "e1mo" <git@e1mo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dokuwiki: 2024-02-06b -> 2025-05-14a
Date: Sun, 01 Jun 2025 16:27:04 +0000
Message-ID: <412975.patch.0fcc894a93b0@nixpkgs.nixlore.dev>
In-Reply-To: <412975@nixpkgs.nixlore.dev>
References: <412975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412975/commits/0fcc894a93b0830056b0c4c559607357d8b0b859
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: <https://www.dokuwiki.org/changes#release_2025-05-14_librarian>

(cherry picked from commit 582681445d5af17103263618322ebc4e933e0ad6)
---
 pkgs/by-name/do/dokuwiki/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/dokuwiki/package.nix b/pkgs/by-name/do/dokuwiki/package.nix
index 2cca5f6d0852..e6fa0135e0af 100644
--- a/pkgs/by-name/do/dokuwiki/package.nix
+++ b/pkgs/by-name/do/dokuwiki/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation rec {
   pname = "dokuwiki";
-  version = "2024-02-06b";
+  version = "2025-05-14a";
 
   src = fetchFromGitHub {
     owner = "dokuwiki";
     repo = pname;
     rev = "release-${version}";
-    sha256 = "sha256-jrxsVBStvRxHCAOGVUkqtzE75wRBiVR+KxSCNuI2vnk=";
+    sha256 = "sha256-kgoBwxmc5LKKup6+UQ96lbrMTbtNAwFE5wLxyw3+cEg=";
   };
 
   preload = writeText "preload.php" ''
