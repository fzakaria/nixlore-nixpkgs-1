From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] s2n-tls: 1.4.17 -> 1.4.19
Date: Sat, 20 Jul 2024 20:57:55 +0000
Message-ID: <328744.patch.44a51ac3afdc@nixpkgs.nixlore.dev>
In-Reply-To: <328744@nixpkgs.nixlore.dev>
References: <328744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328744/commits/44a51ac3afdc9aa3fa38363fb0a3c6fb0fec8258
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes:
- https://github.com/aws/s2n-tls/releases/tag/v1.4.18
- https://github.com/aws/s2n-tls/releases/tag/v1.4.19 (no-op)
---
 pkgs/development/libraries/s2n-tls/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/s2n-tls/default.nix b/pkgs/development/libraries/s2n-tls/default.nix
index 73148c5069af..d8bb4a55ed59 100644
--- a/pkgs/development/libraries/s2n-tls/default.nix
+++ b/pkgs/development/libraries/s2n-tls/default.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation rec {
   pname = "s2n-tls";
-  version = "1.4.17";
+  version = "1.4.19";
 
   src = fetchFromGitHub {
     owner = "aws";
     repo = "s2n-tls";
     rev = "v${version}";
-    hash = "sha256-Go6p+6VidsoN7IMfBp7BMGnIcttaEA0q3CRAKDO5b+c=";
+    hash = "sha256-adZVl0YRI9xF9Qm5sF/7ArnVNaYVgwUjiyY2kxdhavI=";
   };
 
   nativeBuildInputs = [ cmake ];
