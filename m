From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libppd: fix cross build
Date: Thu, 02 Jan 2025 15:36:35 +0000
Message-ID: <370283.patch.ce349edfa415@nixpkgs.nixlore.dev>
In-Reply-To: <370283@nixpkgs.nixlore.dev>
References: <370283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370283/commits/ce349edfa415e0465da6889924aea51355f0981f
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libppd/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/libppd/package.nix b/pkgs/by-name/li/libppd/package.nix
index 39383430208c..1493e22d2c22 100644
--- a/pkgs/by-name/li/libppd/package.nix
+++ b/pkgs/by-name/li/libppd/package.nix
@@ -28,6 +28,7 @@ stdenv.mkDerivation rec {
     cups
   ];
   buildInputs = [
+    cups
     ghostscript
     libcupsfilters
     mupdf
