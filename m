From: "bryanster" <45668775+bryanster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] style: format
Date: Sun, 02 Feb 2025 17:07:14 +0000
Message-ID: <378877.patch.08488fb8b639@nixpkgs.nixlore.dev>
In-Reply-To: <378877@nixpkgs.nixlore.dev>
References: <378877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378877/commits/08488fb8b6391964836e8f6975a3ab1c7b20f81b
X-GitHub-Login: bryanster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ev/evilginx2/package.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ev/evilginx2/package.nix b/pkgs/by-name/ev/evilginx2/package.nix
index 6686d3260c31..f7dbcbd8b4b5 100644
--- a/pkgs/by-name/ev/evilginx2/package.nix
+++ b/pkgs/by-name/ev/evilginx2/package.nix
@@ -1,4 +1,9 @@
-{ stdenv, fetchzip, unzip, lib }:
+{
+  stdenv,
+  fetchzip,
+  unzip,
+  lib,
+}:
 stdenv.mkDerivation {
   pname = "evilginx2";
   version = "3.3.0";
@@ -15,14 +20,14 @@ stdenv.mkDerivation {
   meta = with lib; {
     description = "a man-in-the-middle attack framework used for phishing login credentials along with session cookies";
     longDescription = ''
-    **Evilginx** is a man-in-the-middle attack framework used for phishing login credentials along with session cookies, which in turn allows to bypass 2-factor authentication protection.
+      **Evilginx** is a man-in-the-middle attack framework used for phishing login credentials along with session cookies, which in turn allows to bypass 2-factor authentication protection.
 
-    This tool is a successor to [Evilginx](https://github.com/kgretzky/evilginx), released in 2017, which used a custom version of nginx HTTP server to provide man-in-the-middle functionality to act as a proxy between a browser and phished website.
-    Present version is fully written in GO as a standalone application, which implements its own HTTP and DNS server, making it extremely easy to set up and use.
+      This tool is a successor to [Evilginx](https://github.com/kgretzky/evilginx), released in 2017, which used a custom version of nginx HTTP server to provide man-in-the-middle functionality to act as a proxy between a browser and phished website.
+      Present version is fully written in GO as a standalone application, which implements its own HTTP and DNS server, making it extremely easy to set up and use.
     '';
     homepage = "https://github.com/kgretzky/evilginx2";
     license = licenses.bsd3;
-    mainProgram = "evilginx";
+    mainProgram = "evilginx2";
     platforms = with lib.platforms; [ "x86_64-linux" ];
   };
 }
