From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docling: 2.25.2 -> 2.26.0
Date: Mon, 17 Mar 2025 17:42:08 +0000
Message-ID: <390721.patch.4536f9024b33@nixpkgs.nixlore.dev>
In-Reply-To: <390721@nixpkgs.nixlore.dev>
References: <390721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390721/commits/4536f9024b33e0367ce1049fa437eb01bd1b06cd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/docling/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/docling/default.nix b/pkgs/development/python-modules/docling/default.nix
index b98043ed23f2..21df13d97842 100644
--- a/pkgs/development/python-modules/docling/default.nix
+++ b/pkgs/development/python-modules/docling/default.nix
@@ -48,14 +48,14 @@
 
 buildPythonPackage rec {
   pname = "docling";
-  version = "2.25.2";
+  version = "2.26.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "DS4SD";
     repo = "docling";
     tag = "v${version}";
-    hash = "sha256-QHjcyHxfpmz65EfzNNEmjonGs3YOyMY43J2pIi65LNo=";
+    hash = "sha256-MFMOxNXA/QwQJt/WZmtmmD+OxYxY2LCnutPT4PkZzkw=";
   };
 
   build-system = [
