From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mob: 5.3.3 -> 5.4.0
Date: Wed, 26 Mar 2025 18:01:49 +0000
Message-ID: <393447.patch.544a05b915bd@nixpkgs.nixlore.dev>
In-Reply-To: <393447@nixpkgs.nixlore.dev>
References: <393447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393447/commits/544a05b915bd787eb764c20e75613f2ccdde7003
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mob/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/mob/package.nix b/pkgs/by-name/mo/mob/package.nix
index 789baeb400d1..cef344cd13dd 100644
--- a/pkgs/by-name/mo/mob/package.nix
+++ b/pkgs/by-name/mo/mob/package.nix
@@ -10,13 +10,13 @@
 
 buildGoModule rec {
   pname = "mob";
-  version = "5.3.3";
+  version = "5.4.0";
 
   src = fetchFromGitHub {
     owner = "remotemobprogramming";
     repo = "mob";
     rev = "v${version}";
-    hash = "sha256-ibsaejhqvndeIJMCDIuTwrITtFrI+LJT8IZuAlTZE3E=";
+    hash = "sha256-OTKlasXswrZPfhdHD6tJt8z/e+BbgWa9LrKYhMbG/N4=";
   };
 
   vendorHash = null;
