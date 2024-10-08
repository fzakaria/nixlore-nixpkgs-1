From: "Alexander Ivanov" <saiv46.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] element-desktop 1.11.79 -> 1.11.80
Date: Tue, 08 Oct 2024 18:08:13 +0000
Message-ID: <347322.patch.5789bca9df9e@nixpkgs.nixlore.dev>
In-Reply-To: <347322@nixpkgs.nixlore.dev>
References: <347322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347322/commits/5789bca9df9ed6f1381325278ed352ddbf5ef709
X-GitHub-Login: Saiv46
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/element/pin.nix      | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/element/pin.nix b/pkgs/applications/networking/instant-messengers/element/pin.nix
index 01a4d3c89ecf..ab3e4ddcc4e5 100644
--- a/pkgs/applications/networking/instant-messengers/element/pin.nix
+++ b/pkgs/applications/networking/instant-messengers/element/pin.nix
@@ -1,9 +1,9 @@
 {
-  "version" = "1.11.79";
+  "version" = "1.11.80";
   "hashes" = {
-    "desktopSrcHash" = "sha256-w9JWrStxmiiffu8kKVxM5h8Frxig7v4Vul3YwTnJias=";
-    "desktopYarnHash" = "0fwkdrfhfl6knvx552q2lpp5pd54qbzkm4kx6jvcrdwjk3x4cgqd";
-    "webSrcHash" = "sha256-rla55a0SgeWddXpgaDfsvPcL00NP4DbMDgtc25TM4dw=";
-    "webYarnHash" = "084nm85y2fmzi27i0050hnxa4m2bqcbl7fn33zd1yini8dwr2n7s";
+    "desktopSrcHash" = "sha256-OkFAACUK6IqyhpvdPYiAyiWtOGBYKZ/ZO3EwcgTihTo=";
+    "desktopYarnHash" = "19ly8as7y1a1vwaxzmziwia3idnndf1iyz0l160zc213pd3nzabz";
+    "webSrcHash" = "sha256-GwFRSGBBAxYFHm9AJ9UmNMPyDVJ/4lcIYpLCvJO6JYc=";
+    "webYarnHash" = "09jppx2iijys7ksx3dp8prvhqkc0908kfba1v4p9vhndk30jiyxb";
   };
 }
