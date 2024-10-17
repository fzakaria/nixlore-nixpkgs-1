From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xml-security-c: 2.0.4 -> 3.0.0
Date: Thu, 17 Oct 2024 13:39:30 +0000
Message-ID: <349282.patch.736094aec658@nixpkgs.nixlore.dev>
In-Reply-To: <349282@nixpkgs.nixlore.dev>
References: <349282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349282/commits/736094aec658c6238767beeefb9a1ea46a64c7f7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/xml-security-c/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/xml-security-c/default.nix b/pkgs/development/libraries/xml-security-c/default.nix
index d36804c6bce8..e198848d0fa2 100644
--- a/pkgs/development/libraries/xml-security-c/default.nix
+++ b/pkgs/development/libraries/xml-security-c/default.nix
@@ -15,12 +15,12 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "xml-security-c";
-  version = "2.0.4";
+  version = "3.0.0";
 
   src = fetchgit {
     url = "https://git.shibboleth.net/git/cpp-xml-security";
     rev = finalAttrs.version;
-    hash = "sha256-60A6LqUUGmoZMmIvhuZWjrZl6utp7WLhPe738oNd/AA=";
+    hash = "sha256-D60JtD4p9ERh6sowvwBHtE9XWVm3D8saooagDvA6ZtQ=";
   };
 
   configureFlags = [
