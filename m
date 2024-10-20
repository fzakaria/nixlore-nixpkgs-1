From: "Nicolas Benes" <nbenes.gh@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] imhex: unpin fmt
Date: Sun, 20 Oct 2024 17:03:00 +0000
Message-ID: <350057.patch.080adc466f1c@nixpkgs.nixlore.dev>
In-Reply-To: <350057@nixpkgs.nixlore.dev>
References: <350057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350057/commits/080adc466f1cf4fe279cfc03e6e2cc0b40f7c6a2
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/imhex/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/im/imhex/package.nix b/pkgs/by-name/im/imhex/package.nix
index 2e4ad286a1a0..e8d0a11330f8 100644
--- a/pkgs/by-name/im/imhex/package.nix
+++ b/pkgs/by-name/im/imhex/package.nix
@@ -19,7 +19,7 @@
   python3,
   jansson,
   curl,
-  fmt_8,
+  fmt,
   nlohmann_json,
   yara,
   rsync,
@@ -97,7 +97,7 @@ stdenv'.mkDerivation (finalAttrs: {
     curl
     dbus
     file
-    fmt_8
+    fmt
     glfw3
     gtk3
     jansson
