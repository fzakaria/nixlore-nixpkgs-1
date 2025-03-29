From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] s2n-tls: 1.5.12 -> 1.5.17
Date: Sat, 29 Mar 2025 22:06:37 +0000
Message-ID: <394443.patch.e6fd4ffd2d13@nixpkgs.nixlore.dev>
In-Reply-To: <394443@nixpkgs.nixlore.dev>
References: <394443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394443/commits/e6fd4ffd2d132f54b6ab1c9964098b2df100da43
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes:
- https://github.com/aws/s2n-tls/releases/tag/v1.5.13
- https://github.com/aws/s2n-tls/releases/tag/v1.5.14
- https://github.com/aws/s2n-tls/releases/tag/v1.5.15
- https://github.com/aws/s2n-tls/releases/tag/v1.5.16
- https://github.com/aws/s2n-tls/releases/tag/v1.5.17
---
 pkgs/by-name/s2/s2n-tls/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/s2/s2n-tls/package.nix b/pkgs/by-name/s2/s2n-tls/package.nix
index 450e13b1c12c..51e84aaf2c3b 100644
--- a/pkgs/by-name/s2/s2n-tls/package.nix
+++ b/pkgs/by-name/s2/s2n-tls/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation rec {
   pname = "s2n-tls";
-  version = "1.5.12";
+  version = "1.5.17";
 
   src = fetchFromGitHub {
     owner = "aws";
     repo = "s2n-tls";
     rev = "v${version}";
-    hash = "sha256-kK5/4j4Lvk0dMIi2S/iMUWDeIwfjAXr3ds6prm9Ym3A=";
+    hash = "sha256-ylaWeYLplAi94PQHauI1lG4PJI193TvrAPM7U446cnE=";
   };
 
   nativeBuildInputs = [ cmake ];
