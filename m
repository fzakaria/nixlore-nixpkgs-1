From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] nspr: 4.40 -> 4.41
Date: Sat, 12 Dec 2026 15:19:13 +0000
Message-ID: <601400.patch.8730c5f00054@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/8730c5f00054b42d8072adbdd5a7eff4f337d0b2
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151913.9-geABHftZIm8Uv6T0GOLkoFDRwg6fakvy6AkMHGHAw@z>

https://github.com/mozilla/nspr/releases/tag/NSPR_4_41_RTM
---
 pkgs/by-name/ns/nspr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ns/nspr/package.nix b/pkgs/by-name/ns/nspr/package.nix
index 9784147f643b..681a8d373847 100644
--- a/pkgs/by-name/ns/nspr/package.nix
+++ b/pkgs/by-name/ns/nspr/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nspr";
-  version = "4.40";
+  version = "4.41";
 
   src = fetchurl {
     url = "mirror://mozilla/nspr/releases/v${finalAttrs.version}/src/nspr-${finalAttrs.version}.tar.gz";
-    hash = "sha256-wMGITGJ/Pbeng/fHMUxpUiayBDaWeR0VUZ5+BXjBm9w=";
+    hash = "sha256-xWK43f6TcEt9wHe+AT8BRI/cbBJLGCHA8QRxpxyy6eY=";
   };
 
   patches = [
