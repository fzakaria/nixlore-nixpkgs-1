From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] silice: 0-unstable-2024-07-22 -> 0-unstable-2024-12-02
Date: Tue, 10 Dec 2024 19:20:55 +0000
Message-ID: <364013.patch.ca490fc0b3a3@nixpkgs.nixlore.dev>
In-Reply-To: <364013@nixpkgs.nixlore.dev>
References: <364013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364013/commits/ca490fc0b3a33b86c414774e8741826d54d5d79c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/silice/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/si/silice/package.nix b/pkgs/by-name/si/silice/package.nix
index 4dfc83f9944b..6904e9c43fe8 100644
--- a/pkgs/by-name/si/silice/package.nix
+++ b/pkgs/by-name/si/silice/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "silice";
-  version = "0-unstable-2024-07-22";
+  version = "0-unstable-2024-12-02";
 
   src = fetchFromGitHub {
     owner = "sylefeb";
     repo = "silice";
-    rev = "8f56349f8b143d5a4b9686b1782f1ae66e011be4";
-    hash = "sha256-1y2q41XyQLxjUkWKh8Ky/t3uaQXkm0IgMk9r06vKcRg=";
+    rev = "90d55d277a53bbbfa38d775ca3340845ca906e9e";
+    hash = "sha256-KmrX/9/SlylDnCgErJJJbmMqfTdpG6nR93simIFaQpI=";
     fetchSubmodules = true;
   };
 
