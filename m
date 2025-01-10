From: =?utf-8?q?Th=C3=A9o_Bori?= <theo1.bori@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.loompy: 3.0.7 -> 3.0.8
Date: Fri, 10 Jan 2025 22:26:21 +0000
Message-ID: <372769.patch.eed0550cb6b8@nixpkgs.nixlore.dev>
In-Reply-To: <372769@nixpkgs.nixlore.dev>
References: <372769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372769/commits/eed0550cb6b8f40c2b00623d8ec000451eb0f754
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/loompy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/loompy/default.nix b/pkgs/development/python-modules/loompy/default.nix
index 1240a01be03a..b8e3df74c1c4 100644
--- a/pkgs/development/python-modules/loompy/default.nix
+++ b/pkgs/development/python-modules/loompy/default.nix
@@ -14,12 +14,12 @@
 let
   finalAttrs = {
     pname = "loompy";
-    version = "3.0.7";
+    version = "3.0.8";
     pyproject = true;
 
     src = fetchPypi {
       inherit (finalAttrs) pname version;
-      hash = "sha256-tc33tUc0xr7ToYHRGUevcK8sbg3K3AL9Docd8jL6qPQ=";
+      hash = "sha256-wfSNC/Iaorve7iGgV3VTy6lgnZQ118MraHaGu7WGnKc=";
     };
 
     build-system = [ setuptools ];
