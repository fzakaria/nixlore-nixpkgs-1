From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docling: 2.28.1 -> 2.28.2
Date: Fri, 28 Mar 2025 18:51:10 +0000
Message-ID: <394076.patch.5a0d887a8732@nixpkgs.nixlore.dev>
In-Reply-To: <394076@nixpkgs.nixlore.dev>
References: <394076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394076/commits/5a0d887a87323f8b8c3a9f6fdf7f288e3c4185d1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/docling/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/docling/default.nix b/pkgs/development/python-modules/docling/default.nix
index 6b6074c03837..81e2200a4340 100644
--- a/pkgs/development/python-modules/docling/default.nix
+++ b/pkgs/development/python-modules/docling/default.nix
@@ -50,14 +50,14 @@
 
 buildPythonPackage rec {
   pname = "docling";
-  version = "2.28.1";
+  version = "2.28.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "docling-project";
     repo = "docling";
     tag = "v${version}";
-    hash = "sha256-PVUBwxKa9yKVtXpnyzfZvcfwEndE614N8ElXxqjabZw=";
+    hash = "sha256-YCZhLrukuQ0Y/4h7v6CfD0oMAfcbioqfs5mU9ImtnNM=";
   };
 
   build-system = [
