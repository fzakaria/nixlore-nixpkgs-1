From: "Morgan Helton" <mhelton@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] readarr: add devusb to maintainers
Date: Sat, 26 Oct 2024 16:45:39 +0000
Message-ID: <351483.patch.1387ec743719@nixpkgs.nixlore.dev>
In-Reply-To: <351483@nixpkgs.nixlore.dev>
References: <351483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351483/commits/1387ec743719021c32358e308720cb57d063ec33
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/readarr/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/readarr/package.nix b/pkgs/by-name/re/readarr/package.nix
index af30617f2b17..dc1ebb8c7a72 100644
--- a/pkgs/by-name/re/readarr/package.nix
+++ b/pkgs/by-name/re/readarr/package.nix
@@ -41,11 +41,11 @@ in stdenv.mkDerivation rec {
     tests.smoke-test = nixosTests.readarr;
   };
 
-  meta = with lib; {
+  meta = {
     description = "Usenet/BitTorrent ebook downloader";
     homepage = "https://readarr.com";
-    license = licenses.gpl3;
-    maintainers = [ maintainers.jocelynthode ];
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ jocelynthode devusb ];
     mainProgram = "Readarr";
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
     platforms = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" ];
