From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cozy-drive: 3.40.0 -> 3.41.0
Date: Sat, 30 Nov 2024 06:47:24 +0000
Message-ID: <360322.patch.64fa76daa13a@nixpkgs.nixlore.dev>
In-Reply-To: <360322@nixpkgs.nixlore.dev>
References: <360322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360322/commits/64fa76daa13ab0c17b9eddea82aceb0e0d48d21b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cozy-drive/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/cozy-drive/package.nix b/pkgs/by-name/co/cozy-drive/package.nix
index 5f7c5b0fb2f2..b9e44ebbab77 100644
--- a/pkgs/by-name/co/cozy-drive/package.nix
+++ b/pkgs/by-name/co/cozy-drive/package.nix
@@ -5,11 +5,11 @@
 
 let
   pname = "cozydrive";
-  version = "3.40.0";
+  version = "3.41.0";
 
   src = fetchurl {
     url = "https://github.com/cozy-labs/cozy-desktop/releases/download/v${version}/Cozy-Drive-${version}-x86_64.AppImage";
-    sha256 = "sha256-bKYtuFgKmZj8fFEh/O9HXGm+GQTEbjpe+KsMW5nX1ek=";
+    sha256 = "sha256-cNjr6QpzugVSSS1QrL+KwU5V0KAcupezZZIIQuHBIC8=";
   };
   appimageContents = appimageTools.extract { inherit pname version src; };
 
