From: "goldenboy" <gold3nboy@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] saleae-logic-2: 2.4.13 -> 2.4.22
Date: Sun, 02 Feb 2025 14:12:42 +0000
Message-ID: <378831.patch.7c22280a25e4@nixpkgs.nixlore.dev>
In-Reply-To: <378831@nixpkgs.nixlore.dev>
References: <378831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378831/commits/7c22280a25e473ea12a6423c459e0eec09f07127
X-GitHub-Login: Gold3nb0y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/saleae-logic-2/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sa/saleae-logic-2/package.nix b/pkgs/by-name/sa/saleae-logic-2/package.nix
index 6a447c587660..037a299a2054 100644
--- a/pkgs/by-name/sa/saleae-logic-2/package.nix
+++ b/pkgs/by-name/sa/saleae-logic-2/package.nix
@@ -6,10 +6,10 @@
 }:
 let
   pname = "saleae-logic-2";
-  version = "2.4.13";
+  version = "2.4.22";
   src = fetchurl {
-    url = "https://downloads.saleae.com/logic2/Logic-${version}-linux-x64.AppImage";
-    hash = "sha256-0GIZQKQDY3arDUlxjQKWOHDB3j76xVwkx5H+8q+d0Rc=";
+    url = "https://downloads2.saleae.com/logic2/Logic-${version}-linux-x64.AppImage";
+    hash = "sha256-MMuuSYOVw4O/JDsXz9OneUyJMNLUUCBpAMRqCs64khk=";
   };
   desktopItem = makeDesktopItem {
     name = "saleae-logic-2";
