From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtk4-layer-shell: fix cross compilation
Date: Tue, 19 Nov 2024 11:38:07 +0000
Message-ID: <357230.patch.d4ea27eb318e@nixpkgs.nixlore.dev>
In-Reply-To: <357230@nixpkgs.nixlore.dev>
References: <357230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357230/commits/d4ea27eb318e363ea7c9c8753832fda328c5ac1c
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gt/gtk4-layer-shell/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gt/gtk4-layer-shell/package.nix b/pkgs/by-name/gt/gtk4-layer-shell/package.nix
index 132868b01e54..f4024eafcaf7 100644
--- a/pkgs/by-name/gt/gtk4-layer-shell/package.nix
+++ b/pkgs/by-name/gt/gtk4-layer-shell/package.nix
@@ -45,12 +45,12 @@ stdenv.mkDerivation (finalAttrs: {
     docbook_xml_dtd_43
     vala
     wayland-scanner
-    wayland-protocols
   ];
 
   buildInputs = [
-    wayland
     gtk4
+    wayland
+    wayland-protocols
   ];
 
   mesonFlags = [
