From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] argparse: 3.1 -> 3.2
Date: Sun, 26 Jan 2025 00:39:43 +0000
Message-ID: <376843.patch.be1df66c9dbf@nixpkgs.nixlore.dev>
In-Reply-To: <376843@nixpkgs.nixlore.dev>
References: <376843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376843/commits/be1df66c9dbf0ed6807aa3b0a2bf70654e772dbd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/argparse/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ar/argparse/package.nix b/pkgs/by-name/ar/argparse/package.nix
index a12aba8b1098..fdc58a33f769 100644
--- a/pkgs/by-name/ar/argparse/package.nix
+++ b/pkgs/by-name/ar/argparse/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation rec {
   pname = "argparse";
-  version = "3.1";
+  version = "3.2";
 
   src = fetchFromGitHub {
     owner = "p-ranav";
     repo = "argparse";
     rev = "v${version}";
-    sha256 = "sha256-JH9t/e/6RaSz+3LjmuNBYOy5gJT3zA+Vz4CxuwEXlvA=";
+    sha256 = "sha256-w4IU8Yr+zPFOo7xR4YMHlqNJcEov4KU/ppDYrgsGlxM=";
   };
 
   postPatch = ''
