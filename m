From: "Max Guppy" <theonly@mrcat.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libfprint: 1.94.8 -> 1.94.9
Date: Mon, 10 Mar 2025 08:58:35 +0000
Message-ID: <388631.patch.1fa0aedad305@nixpkgs.nixlore.dev>
In-Reply-To: <388631@nixpkgs.nixlore.dev>
References: <388631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388631/commits/1fa0aedad305a5b9c4949c2d3579a892c42a6594
X-GitHub-Login: TheOnlyMrCat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libfprint/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libfprint/package.nix b/pkgs/by-name/li/libfprint/package.nix
index 7e0894f6b97b..dbb3a8d3ecab 100644
--- a/pkgs/by-name/li/libfprint/package.nix
+++ b/pkgs/by-name/li/libfprint/package.nix
@@ -9,18 +9,18 @@
   gusb,
   pixman,
   glib,
-  nss,
   gobject-introspection,
   cairo,
   libgudev,
   gtk-doc,
   docbook-xsl-nons,
   docbook_xml_dtd_43,
+  openssl,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libfprint";
-  version = "1.94.8";
+  version = "1.94.9";
   outputs = [
     "out"
     "devdoc"
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "libfprint";
     repo = "libfprint";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-PZr4ZeVnuCKYfI8CKvRqBwalxsz9Ka17kSuLflwl7mE=";
+    hash = "sha256-UiUdZokgi27LlyO419dd+NIcQD2RSUfdsC08sW3qzko=";
   };
 
   postPatch = ''
@@ -57,9 +57,9 @@ stdenv.mkDerivation (finalAttrs: {
     gusb
     pixman
     glib
-    nss
     cairo
     libgudev
+    openssl
   ];
 
   mesonFlags = [
