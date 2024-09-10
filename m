From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.html2image: 2.0.4.3 -> 2.0.5
Date: Tue, 10 Sep 2024 02:17:10 +0000
Message-ID: <340907.patch.c6409268aaf7@nixpkgs.nixlore.dev>
In-Reply-To: <340907@nixpkgs.nixlore.dev>
References: <340907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340907/commits/c6409268aaf79f9d6902bcf39b4ef2cba6a3969b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/html2image/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/html2image/default.nix b/pkgs/development/python-modules/html2image/default.nix
index 4d7252b1c305..c53b9280eb59 100644
--- a/pkgs/development/python-modules/html2image/default.nix
+++ b/pkgs/development/python-modules/html2image/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "html2image";
-  version = "2.0.4.3";
+  version = "2.0.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "vgalin";
     repo = "html2image";
-    rev = version;
-    hash = "sha256-BDl2Kibp1WOAOYNlXa2aaEgQTitk+OZu72OgytciZYI=";
+    rev = "refs/tags/${version}";
+    hash = "sha256-k5y89nUF+fhUj9uzTAPkkAdOb2TsTL2jm/ZXwHlxu/A=";
   };
 
   postPatch = ''
