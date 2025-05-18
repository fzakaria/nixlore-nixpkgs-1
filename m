From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ggobi: mark as broken
Date: Sun, 18 May 2025 12:45:09 +0000
Message-ID: <408374.patch.5176aa4a9f84@nixpkgs.nixlore.dev>
In-Reply-To: <408374@nixpkgs.nixlore.dev>
References: <408374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408374/commits/5176aa4a9f84ff4ce68db798801c91fffcf25c9c
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gg/ggobi/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gg/ggobi/package.nix b/pkgs/by-name/gg/ggobi/package.nix
index 14c7748c3b5b..3a6e31979699 100644
--- a/pkgs/by-name/gg/ggobi/package.nix
+++ b/pkgs/by-name/gg/ggobi/package.nix
@@ -27,6 +27,7 @@ stdenv.mkDerivation rec {
   hardeningDisable = [ "format" ];
 
   meta = with lib; {
+    broken = true;
     description = "Visualization program for exploring high-dimensional data";
     homepage = "http://www.ggobi.org/";
     license = licenses.cpl10;
