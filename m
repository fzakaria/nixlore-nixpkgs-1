From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uftp: 5.0.4 -> 5.0.5
Date: Sat, 12 Dec 2026 12:51:56 +0000
Message-ID: <601328.patch.15994d5f75c2@nixpkgs.nixlore.dev>
In-Reply-To: <601328@nixpkgs.nixlore.dev>
References: <601328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601328/commits/15994d5f75c2606b73913f34aadd9865e4cb7e85
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uf/uftp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/uf/uftp/package.nix b/pkgs/by-name/uf/uftp/package.nix
index e7dcd37df0de..efbe0c367f93 100644
--- a/pkgs/by-name/uf/uftp/package.nix
+++ b/pkgs/by-name/uf/uftp/package.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "uftp";
-  version = "5.0.4";
+  version = "5.0.5";
 
   src = fetchurl {
     url = "mirror://sourceforge/uftp-multicast/source-tar/uftp-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-UN8/Dlnr1Z7RubyK+ZGgGH3xTZKBiP9fYsPWWtzRE6s=";
+    sha256 = "sha256-DzzT1/EK0jC6MzXIoQQGvSW/GHq/xRlyCuzWyNVmYUQ=";
   };
 
   buildInputs = [ openssl ];
