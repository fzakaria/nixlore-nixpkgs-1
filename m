From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libinput-gestures: 2.78 -> 2.79
Date: Thu, 30 Jan 2025 12:46:05 +0000
Message-ID: <377961.patch.429fceb22aed@nixpkgs.nixlore.dev>
In-Reply-To: <377961@nixpkgs.nixlore.dev>
References: <377961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377961/commits/429fceb22aed5e4fcfa299b762f3c1f705b454e3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libinput-gestures/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libinput-gestures/package.nix b/pkgs/by-name/li/libinput-gestures/package.nix
index af6a52b6f441..791ba50e287a 100644
--- a/pkgs/by-name/li/libinput-gestures/package.nix
+++ b/pkgs/by-name/li/libinput-gestures/package.nix
@@ -12,13 +12,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "libinput-gestures";
-  version = "2.78";
+  version = "2.79";
 
   src = fetchFromGitHub {
     owner = "bulletmark";
     repo = "libinput-gestures";
     tag = finalAttrs.version;
-    hash = "sha256-J9+KbaZYDPJzl/AE1gq6KNXIJns+XxoAL1oOSy7UTtY=";
+    hash = "sha256-oMteEOx2bwPBLgxB9uSE7zuR5vmuqX6J1Tk5nxefWa4=";
   };
   patches = [
     ./0001-hardcode-name.patch
