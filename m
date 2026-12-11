From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aurelia: 0.5.7 -> 0.5.8
Date: Fri, 11 Dec 2026 15:27:56 +0000
Message-ID: <600854.patch.bab4284bb341@nixpkgs.nixlore.dev>
In-Reply-To: <600854@nixpkgs.nixlore.dev>
References: <600854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600854/commits/bab4284bb341fafc5177ba9863d1b7fc396c402f
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Drackrath/Aurelia/releases/tag/v0.5.8
---
 pkgs/by-name/au/aurelia/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/au/aurelia/package.nix b/pkgs/by-name/au/aurelia/package.nix
index bb017d8c0775..61a0c4c9c525 100644
--- a/pkgs/by-name/au/aurelia/package.nix
+++ b/pkgs/by-name/au/aurelia/package.nix
@@ -15,7 +15,7 @@
 
 rustPackages_1_100.rustPlatform.buildRustPackage (finalAttrs: {
   pname = "aurelia";
-  version = "0.5.7";
+  version = "0.5.8";
 
   __structuredAttrs = true;
 
@@ -23,7 +23,7 @@ rustPackages_1_100.rustPlatform.buildRustPackage (finalAttrs: {
     owner = "Drackrath";
     repo = "Aurelia";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9qgTdFaGWKDVGnhFx0dJqJnoEQJvC88V8uy8uSgIaeA=";
+    hash = "sha256-I38yMaHmzlpRcjJfTh2a1VUkvvA2Zqfjjs8KiJXvOeU=";
   };
 
   nativeBuildInputs = [ pkg-config ];
@@ -34,7 +34,7 @@ rustPackages_1_100.rustPlatform.buildRustPackage (finalAttrs: {
     xz
   ];
 
-  cargoHash = "sha256-eNpYSVqWdFI/Lt6ys+ttVtN6oPRz+Dg0NUekZ4oGHFQ=";
+  cargoHash = "sha256-hbOwKdSpLnkVuO/lzW+xvk2r3nFiRejNNQtUbl2FAU4=";
 
   nativeCheckInputs = [
     cacert
