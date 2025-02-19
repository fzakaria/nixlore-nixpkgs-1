From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wsjtx: 2.6.1 -> 2.7.0
Date: Wed, 19 Feb 2025 22:51:13 +0000
Message-ID: <383496.patch.3eadb5a52c14@nixpkgs.nixlore.dev>
In-Reply-To: <383496@nixpkgs.nixlore.dev>
References: <383496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383496/commits/3eadb5a52c148a44cbcb3e46690acb21a8ca888e
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/applications/radio/wsjtx/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/radio/wsjtx/default.nix b/pkgs/applications/radio/wsjtx/default.nix
index ef3eb6b003f6..d67e875f5bd6 100644
--- a/pkgs/applications/radio/wsjtx/default.nix
+++ b/pkgs/applications/radio/wsjtx/default.nix
@@ -23,12 +23,12 @@
 
 stdenv.mkDerivation rec {
   pname = "wsjtx";
-  version = "2.6.1";
+  version = "2.7.0";
 
   src = fetchgit {
     url = "http://git.code.sf.net/p/wsjt/wsjtx";
     rev = "wsjtx-${version}";
-    hash = "sha256-fELx3B9JqCCL5vaIHab3of5ah9qdu5lemqjUnvY5DdM=";
+    hash = "sha256-AAPZTJUhz3x/28B9rk2uwFs1bkcEvaj+hOzAjpsFALQ=";
   };
 
   nativeBuildInputs = [
