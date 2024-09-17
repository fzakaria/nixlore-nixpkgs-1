From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alpaca: 1.1.1 -> 2.0.2
Date: Tue, 17 Sep 2024 11:35:04 +0000
Message-ID: <342515.patch.d6e14935fc81@nixpkgs.nixlore.dev>
In-Reply-To: <342515@nixpkgs.nixlore.dev>
References: <342515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342515/commits/d6e14935fc81ee7b858320930cbae3496ecd5679
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alpaca/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/al/alpaca/package.nix b/pkgs/by-name/al/alpaca/package.nix
index 9c424aa2e74b..f995266f5b31 100644
--- a/pkgs/by-name/al/alpaca/package.nix
+++ b/pkgs/by-name/al/alpaca/package.nix
@@ -17,14 +17,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "alpaca";
-  version = "1.1.1";
+  version = "2.0.2";
   pyproject = false; # Built with meson
 
   src = fetchFromGitHub {
     owner = "Jeffser";
     repo = "Alpaca";
-    rev = version;
-    hash = "sha256-FFMclm+IUEU4cQZ0+uJHDCHytgW8+fygooWw3Nc1jxM=";
+    rev = "refs/tags/${version}";
+    hash = "sha256-NDMkbIfhvfP4QUuf9jisREjqwcDTn/HApyHGrmGLhPQ=";
   };
 
   nativeBuildInputs = [
