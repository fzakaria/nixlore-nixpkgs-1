From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] calligraphy: 1.0.1 -> 1.2.0
Date: Fri, 27 Jun 2025 00:00:19 +0000
Message-ID: <420378.patch.a7cf16754c79@nixpkgs.nixlore.dev>
In-Reply-To: <420378@nixpkgs.nixlore.dev>
References: <420378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420378/commits/a7cf16754c79f5bd2ce3e57f39a1470ca12a3265
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/calligraphy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/calligraphy/package.nix b/pkgs/by-name/ca/calligraphy/package.nix
index 88856bd21adc..862f3427f5d3 100644
--- a/pkgs/by-name/ca/calligraphy/package.nix
+++ b/pkgs/by-name/ca/calligraphy/package.nix
@@ -13,7 +13,7 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "calligraphy";
-  version = "1.0.1";
+  version = "1.2.0";
   pyproject = false; # Built with meson
 
   src = fetchFromGitLab {
@@ -21,7 +21,7 @@ python3Packages.buildPythonApplication rec {
     owner = "GeopJr";
     repo = "Calligraphy";
     rev = "refs/tags/v${version}";
-    hash = "sha256-Vqbrt8zS2PL4Fhc421DY+IkjD4nuGqSNTLlE8IYSmcI=";
+    hash = "sha256-KDml96oxnmTygTC+3rZ//wKv7xDSjw37+UHu3a3zuO4=";
   };
 
   nativeBuildInputs = [
