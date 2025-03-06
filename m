From: "Stefan Weigl-Bosker" <stefan@s00.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wmenu: 0.1.9 -> 0.1.9-unstable-2025-03-01
Date: Thu, 06 Mar 2025 21:41:39 +0000
Message-ID: <387736.patch.a44fc64c5fed@nixpkgs.nixlore.dev>
In-Reply-To: <387736@nixpkgs.nixlore.dev>
References: <387736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387736/commits/a44fc64c5fedd443fecffc5274a8ada068de4cb1
X-GitHub-Login: sweiglbosker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes a rendering issue that affects all upstream wlroots compositors: https://codeberg.org/adnano/wmenu/issues/14.
---
 pkgs/by-name/wm/wmenu/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wm/wmenu/package.nix b/pkgs/by-name/wm/wmenu/package.nix
index faa58a57799a..e5704bc65656 100644
--- a/pkgs/by-name/wm/wmenu/package.nix
+++ b/pkgs/by-name/wm/wmenu/package.nix
@@ -16,7 +16,7 @@
 
 stdenv.mkDerivation rec {
   pname = "wmenu";
-  version = "0.1.9";
+  version = "0.1.9-unstable-2025-03-01";
 
   strictDeps = true;
 
@@ -24,8 +24,8 @@ stdenv.mkDerivation rec {
     domain = "codeberg.org";
     owner = "adnano";
     repo = "wmenu";
-    rev = version;
-    hash = "sha256-TF5BvgThvTOqxyfz5Zt/Z1cqjFJwvla+dgdyvz7Zhrg=";
+    rev = "fc69aa6e2bccca461a0bd0c10b448b64ccda1d42";
+    hash = "sha256-ZssptllD6LPQUinKZime9A1dZJ3CkQvp+DUmk+iyaOA=";
   };
 
   nativeBuildInputs = [
