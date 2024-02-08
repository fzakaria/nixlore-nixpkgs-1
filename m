From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.litellm: 1.22.3 -> 1.23.0
Date: Thu, 08 Feb 2024 02:16:37 +0000
Message-ID: <287110.patch.2932d5c239d3@nixpkgs.nixlore.dev>
In-Reply-To: <287110@nixpkgs.nixlore.dev>
References: <287110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287110/commits/2932d5c239d3857781b5e45d5f7c9b5a4496e598
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/litellm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/litellm/default.nix b/pkgs/development/python-modules/litellm/default.nix
index 6d2905206a7a..d34dece547a9 100644
--- a/pkgs/development/python-modules/litellm/default.nix
+++ b/pkgs/development/python-modules/litellm/default.nix
@@ -14,7 +14,7 @@
 , aiohttp
 }:
 let
-  version = "1.22.3";
+  version = "1.23.0";
 in
 buildPythonPackage {
   pname = "litellm";
@@ -25,7 +25,7 @@ buildPythonPackage {
     owner = "BerriAI";
     repo = "litellm";
     rev = "refs/tags/v${version}";
-    hash = "sha256-80XEbc0DW4CWGIAjbV2bossAKqvmqZqfZoFZi8H4NNc=";
+    hash = "sha256-Pl3Fet0TvGrNHNw4ssUMqa+UhzBYgqTydNfD96TeY7I=";
   };
 
   postPatch = ''
