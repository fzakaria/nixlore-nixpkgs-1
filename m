From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] python312Packages.elementpath: refactor
Date: Thu, 28 Mar 2024 21:00:33 +0000
Message-ID: <299840.patch.40487cd275cd@nixpkgs.nixlore.dev>
In-Reply-To: <299840@nixpkgs.nixlore.dev>
References: <299840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299840/commits/40487cd275cd02782a43d8cf36f6d74ff779fb3d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/elementpath/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/elementpath/default.nix b/pkgs/development/python-modules/elementpath/default.nix
index 79389d56fc70..67254091bc03 100644
--- a/pkgs/development/python-modules/elementpath/default.nix
+++ b/pkgs/development/python-modules/elementpath/default.nix
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     hash = "sha256-DE8XAZwYzbYaTJoBNqHR0x4Wigmke+/zgj562X391qM=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     setuptools
   ];
 
