From: "Philipp Riegger" <philipp@riegger.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/32] openconnect: 9.12 -> 9.12-unstable-2024-12-28
Date: Fri, 03 Jan 2025 10:28:48 +0000
Message-ID: <370551.patch.3bd7caa3d45f@nixpkgs.nixlore.dev>
In-Reply-To: <370551@nixpkgs.nixlore.dev>
References: <370551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370551/commits/3bd7caa3d45f3a41fb5b1028526292e69b3283f6
X-GitHub-Login: priegger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/openconnect/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/networking/openconnect/default.nix b/pkgs/tools/networking/openconnect/default.nix
index 84d80d5eca41..1bfc8a45be61 100644
--- a/pkgs/tools/networking/openconnect/default.nix
+++ b/pkgs/tools/networking/openconnect/default.nix
@@ -11,11 +11,11 @@ let
     };
 in
 rec {
-  openconnect = common rec {
-    version = "9.12";
+  openconnect = common {
+    version = "9.12-unstable-2024-12-28";
     src = fetchurl {
-      url = "ftp://ftp.infradead.org/pub/openconnect/openconnect-${version}.tar.gz";
-      sha256 = "sha256-or7c46pN/nXjbkB+SOjovJHUbe9TNayVZPv5G9SyQT4=";
+      url = "https://gitlab.com/openconnect/openconnect/-/archive/3e36871d6dd3dc476b259a39fcb3925af4ca5c0d/openconnect-3e36871d6dd3dc476b259a39fcb3925af4ca5c0d.tar.gz";
+      sha256 = "sha256-PILOO+lKjVbBMPsmttHIAXtqtackTpJ4aFMpFsIJ2PU=";
     };
   };
 
