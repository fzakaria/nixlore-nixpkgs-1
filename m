From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] python312Packages.ha-ffmpeg: 3.2.1 -> 3.2.2
Date: Fri, 08 Nov 2024 20:20:36 +0000
Message-ID: <354584.patch.e816e3552390@nixpkgs.nixlore.dev>
In-Reply-To: <354584@nixpkgs.nixlore.dev>
References: <354584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354584/commits/e816e355239021519ac261aa82215c70633f8185
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/home-assistant-libs/ha-ffmpeg/releases/tag/3.2.2
---
 pkgs/development/python-modules/ha-ffmpeg/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ha-ffmpeg/default.nix b/pkgs/development/python-modules/ha-ffmpeg/default.nix
index e8d1537b58ba..c765c22428ff 100644
--- a/pkgs/development/python-modules/ha-ffmpeg/default.nix
+++ b/pkgs/development/python-modules/ha-ffmpeg/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "ha-ffmpeg";
-  version = "3.2.1";
+  version = "3.2.2";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "home-assistant-libs";
     repo = "ha-ffmpeg";
     rev = "refs/tags/${version}";
-    hash = "sha256-Yu23kRChPbq/9sKvu9uY4qtKXX7CVNagZX9Z6ZzDqcw=";
+    hash = "sha256-TbSoKoOiLx3O7iykiTri5GBHGj7WoB8iSCpFIrV4ZgU=";
   };
 
   build-system = [ setuptools ];
