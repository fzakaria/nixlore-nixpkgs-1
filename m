From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] retroarch-assets: 1.20.0-unstable-2025-01-30 -> 1.20.0-unstable-2025-03-09
Date: Sat, 15 Mar 2025 23:59:32 +0000
Message-ID: <390252.patch.6e97a154a387@nixpkgs.nixlore.dev>
In-Reply-To: <390252@nixpkgs.nixlore.dev>
References: <390252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390252/commits/6e97a154a38726714395828fd3453a42595bb1e1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/retroarch-assets/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/retroarch-assets/package.nix b/pkgs/by-name/re/retroarch-assets/package.nix
index 5eb07305a93e..458076efca65 100644
--- a/pkgs/by-name/re/retroarch-assets/package.nix
+++ b/pkgs/by-name/re/retroarch-assets/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "retroarch-assets";
-  version = "1.20.0-unstable-2025-01-30";
+  version = "1.20.0-unstable-2025-03-09";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "retroarch-assets";
-    rev = "9afd2b8a9d16fc25c5a046122bc0d2b3c965980e";
-    hash = "sha256-PWwq9aNj0u+Dc9Q7lSRivER1Fd42H6u2auU/XLlg61k=";
+    rev = "fb39cdde6dfaea2c98218d28c71b14afc632fa03";
+    hash = "sha256-2ytGtoci0xd10KrYGwMsGbXoT402DiokSVlCek8nhyI=";
   };
 
   makeFlags = [
