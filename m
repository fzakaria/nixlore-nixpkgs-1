From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gef: 2024.06 -> 2025.01
Date: Mon, 13 Jan 2025 13:22:17 +0000
Message-ID: <373445.patch.aff0814876a8@nixpkgs.nixlore.dev>
In-Reply-To: <373445@nixpkgs.nixlore.dev>
References: <373445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373445/commits/aff0814876a8415e14462a2c9ec4629660929a50
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gef/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/gef/package.nix b/pkgs/by-name/ge/gef/package.nix
index 9d95573a14d1..8100e46bc53c 100644
--- a/pkgs/by-name/ge/gef/package.nix
+++ b/pkgs/by-name/ge/gef/package.nix
@@ -25,13 +25,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "gef";
-  version = "2024.06";
+  version = "2025.01";
 
   src = fetchFromGitHub {
     owner = "hugsy";
     repo = "gef";
     rev = version;
-    sha256 = "sha256-fo8hC2T2WDcG0MQffPm2QBPR89EPiqctkUJC40PeyWg=";
+    sha256 = "sha256-JM9zH1wWEdjpBafnxMIFtePjXWf3UOXhBSWZCXEOzKw=";
   };
 
   dontBuild = true;
