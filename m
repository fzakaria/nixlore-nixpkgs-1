From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] gettext: 0.22 -> 0.22.1
Date: Thu, 28 Mar 2024 03:55:15 +0000
Message-ID: <299647.patch.2acc5242e828@nixpkgs.nixlore.dev>
In-Reply-To: <299647@nixpkgs.nixlore.dev>
References: <299647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299647/commits/2acc5242e828bd7c14bd773ae4a4b7d90404c63d
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gettext/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/gettext/package.nix b/pkgs/by-name/ge/gettext/package.nix
index 65e6217affbf..81d79f6455ed 100644
--- a/pkgs/by-name/ge/gettext/package.nix
+++ b/pkgs/by-name/ge/gettext/package.nix
@@ -18,11 +18,11 @@
 
 stdenv.mkDerivation (finalAttrs: ({
   pname = "gettext";
-  version = "0.22";
+  version = "0.22.1";
 
   src = fetchurl {
     url = "mirror://gnu/gettext/gettext-${finalAttrs.version}.tar.gz";
-    hash = "sha256-SfCJvhG0kBcLvwntL1Hl9Rd/Vb5MxmUEpYYYIOD7Bqs=";
+    hash = "sha256-5QmVOYjotLPmRW+q2prpDudLCbRC6wbLfL4Ilhf7rYU=";
   };
 
   patches = [
