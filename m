From: "Craft" <djcraft@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] greetd: 0.9.0 -> 0.10.0
Date: Fri, 17 May 2024 16:02:54 +0000
Message-ID: <312468.patch.ff72ca2cc442@nixpkgs.nixlore.dev>
In-Reply-To: <312468@nixpkgs.nixlore.dev>
References: <312468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312468/commits/ff72ca2cc442266f8a800bd789375708b1766e70
X-GitHub-Login: crftbt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updating greetd from 0.9.0 to 0.10.0 with sha256 from nurl. How do you get the cargoHash?
---
 pkgs/applications/display-managers/greetd/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/display-managers/greetd/default.nix b/pkgs/applications/display-managers/greetd/default.nix
index 3a4d385f4f6c..e26e304d98c6 100644
--- a/pkgs/applications/display-managers/greetd/default.nix
+++ b/pkgs/applications/display-managers/greetd/default.nix
@@ -8,13 +8,13 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "greetd";
-  version = "0.9.0";
+  version = "0.10.0";
 
   src = fetchFromSourcehut {
     owner = "~kennylevinsen";
     repo = pname;
     rev = version;
-    sha256 = "sha256-w68iKabVVIHB+ujCd5q+L4T6+Tfqedou3wXOuMGi6aw=";
+    sha256 = "sha256-QFxE5c4XDOBa3rKpUFur6xOG+5m0NSCOWo7960ZWEow=";
   };
 
   cargoHash = "sha256-vn1ih4YXsltR1zdy7BzS3CSJO9Uewx/654lRTSkWV0k=";
