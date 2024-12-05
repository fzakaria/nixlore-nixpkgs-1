From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] nheko: unpin Boost
Date: Thu, 05 Dec 2024 15:39:50 +0000
Message-ID: <362112.patch.b15f8dd1a502@nixpkgs.nixlore.dev>
In-Reply-To: <362112@nixpkgs.nixlore.dev>
References: <362112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362112/commits/b15f8dd1a502cde4e632f4d51d1d184702c95761
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nh/nheko/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nh/nheko/package.nix b/pkgs/by-name/nh/nheko/package.nix
index 2e1bf3126d75..e9e0a5141818 100644
--- a/pkgs/by-name/nh/nheko/package.nix
+++ b/pkgs/by-name/nh/nheko/package.nix
@@ -5,7 +5,7 @@
   cmake,
   asciidoc,
   pkg-config,
-  boost179,
+  boost,
   cmark,
   coeurl,
   curl,
@@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
 
   buildInputs =
     [
-      boost179
+      boost
       cmark
       coeurl
       curl
