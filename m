From: =?utf-8?q?=E5=8C=97=E9=9B=81=E4=BA=91=E4=BE=9D?= <14120445+BeiyanYunyi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Apply suggestions from code review
Date: Thu, 11 Jul 2024 18:41:35 +0000
Message-ID: <326367.patch.fad51b4165d4@nixpkgs.nixlore.dev>
In-Reply-To: <326367@nixpkgs.nixlore.dev>
References: <326367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326367/commits/fad51b4165d493b0946474ee7868f73b30451571
X-GitHub-Login: BeiyanYunyi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
---
 pkgs/by-name/hi/hiddify-next/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hi/hiddify-next/package.nix b/pkgs/by-name/hi/hiddify-next/package.nix
index c91565f92c56..4eed73ce5df4 100644
--- a/pkgs/by-name/hi/hiddify-next/package.nix
+++ b/pkgs/by-name/hi/hiddify-next/package.nix
@@ -82,8 +82,12 @@ in flutter.buildFlutterApplication {
   };
 
   meta = with lib; {
-    description = "Multi-platform auto-proxy client, supporting Sing-box, X-ray, TUIC, Hysteria, Reality, Trojan, SSH etc. It’s an open-source, secure and ad-free. ";
-    homepage = "https://github.com/hiddify/hiddify-next/";
+    description = "Multi-platform auto-proxy client";
+    longDescription = ''
+      Multi-platform auto-proxy client, supporting Sing-box, X-ray, TUIC, Hysteria,
+      Reality, Trojan, SSH etc. It’s an open-source, secure and ad-free.
+    '';
+    homepage = "https://hiddify.com";
     mainProgram = "hiddify";
     license = licenses.cc-by-nc-sa-40;
     platforms = platforms.linux;
