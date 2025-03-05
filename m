From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] mesa-gl-headers: add DRI header
Date: Wed, 05 Mar 2025 13:35:47 +0000
Message-ID: <387292.patch.70ae8dcec8c5@nixpkgs.nixlore.dev>
In-Reply-To: <387292@nixpkgs.nixlore.dev>
References: <387292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387292/commits/70ae8dcec8c5482e819a6b9d117f986a4e0767f6
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mesa/headers.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/mesa/headers.nix b/pkgs/development/libraries/mesa/headers.nix
index 314e1ac5efad..e5447aafa3ce 100644
--- a/pkgs/development/libraries/mesa/headers.nix
+++ b/pkgs/development/libraries/mesa/headers.nix
@@ -7,6 +7,7 @@
 let
   common = import ./common.nix { inherit lib fetchFromGitLab; };
   headers = [
+    "include/GL/internal/dri_interface.h"
     "include/EGL/eglext_angle.h"
     "include/EGL/eglmesaext.h"
   ];
