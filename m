From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.segno: 1.6.1 -> 1.6.6
Date: Sat, 22 Mar 2025 11:23:11 +0000
Message-ID: <392068.patch.131e89a3ae0e@nixpkgs.nixlore.dev>
In-Reply-To: <392068@nixpkgs.nixlore.dev>
References: <392068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392068/commits/131e89a3ae0e4c4144beac5c5500d1fe755eae65
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/segno/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/segno/default.nix b/pkgs/development/python-modules/segno/default.nix
index 208672eef9a2..bce0dbeb94bb 100644
--- a/pkgs/development/python-modules/segno/default.nix
+++ b/pkgs/development/python-modules/segno/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage rec {
   pname = "segno";
-  version = "1.6.1";
+  version = "1.6.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "heuer";
     repo = "segno";
     tag = version;
-    hash = "sha256-5CDrQhbgUydz1ORp4ktZwhcgbJxQq1snKIAA0v4mZ00=";
+    hash = "sha256-A6lESmVogypit0SDeG4g9axn3+welSqTt1A17BNLmvU=";
   };
 
   nativeBuildInputs = [ flit-core ];
@@ -46,7 +46,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "segno" ];
 
   meta = with lib; {
-    changelog = "https://github.com/heuer/segno/releases/tag/${version}";
+    changelog = "https://github.com/heuer/segno/releases/tag/${src.tag}";
     description = "QR Code and Micro QR Code encoder";
     mainProgram = "segno";
     homepage = "https://github.com/heuer/segno/";
