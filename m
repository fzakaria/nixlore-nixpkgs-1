From: "Yejun Su" <goofan.su@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] aporetic-bin: 1.1.0 -> 1.2.0
Date: Sat, 12 Jul 2025 08:30:53 +0000
Message-ID: <424539.patch.8acc71bb6f9b@nixpkgs.nixlore.dev>
In-Reply-To: <424539@nixpkgs.nixlore.dev>
References: <424539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424539/commits/8acc71bb6f9be7d75b973bbb24f8548b859e3c1f
X-GitHub-Login: goofansu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/aporetic-bin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ap/aporetic-bin/package.nix b/pkgs/by-name/ap/aporetic-bin/package.nix
index fe9d0b1753d2..a0b62ae3f690 100644
--- a/pkgs/by-name/ap/aporetic-bin/package.nix
+++ b/pkgs/by-name/ap/aporetic-bin/package.nix
@@ -6,13 +6,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "aporetic-bin";
-  version = "1.1.0";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "protesilaos";
     repo = "aporetic";
     tag = finalAttrs.version;
-    hash = "sha256-5lPViAo9SztOdds6HEmKJpT17tgcxmU/voXDffxTMDI=";
+    hash = "sha256-1BbuC/mWEcXJxzDppvsukhNtdOLz0QosD6QqI/93Khc=";
   };
 
   installPhase = ''
