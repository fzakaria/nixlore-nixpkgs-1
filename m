From: "Zacharie Dubrulle" <dubrullezacharie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtk4-layer-shell: add `wayland-protocols` as a dependency to fix segfault
Date: Mon, 16 Sep 2024 12:08:14 +0000
Message-ID: <342284.patch.8e572a79583e@nixpkgs.nixlore.dev>
In-Reply-To: <342284@nixpkgs.nixlore.dev>
References: <342284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342284/commits/8e572a79583e9d1c2099a4c46963ec51b78389ca
X-GitHub-Login: Rayzeq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gtk4-layer-shell/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/gtk4-layer-shell/default.nix b/pkgs/development/libraries/gtk4-layer-shell/default.nix
index 35cbb026fbc3..14df22925dc0 100644
--- a/pkgs/development/libraries/gtk4-layer-shell/default.nix
+++ b/pkgs/development/libraries/gtk4-layer-shell/default.nix
@@ -7,6 +7,7 @@
 , gtk-doc
 , docbook-xsl-nons
 , docbook_xml_dtd_43
+, wayland-protocols
 , wayland-scanner
 , wayland
 , gtk4
@@ -44,6 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
     docbook_xml_dtd_43
     vala
     wayland-scanner
+    wayland-protocols
   ];
 
   buildInputs = [
