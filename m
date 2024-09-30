From: "Anders Rytter Hansen" <andersrh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tradingview 2.8.1 -> 2.9.2
Date: Mon, 30 Sep 2024 06:15:46 +0000
Message-ID: <345433.patch.7f4f731b8569@nixpkgs.nixlore.dev>
In-Reply-To: <345433@nixpkgs.nixlore.dev>
References: <345433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345433/commits/7f4f731b8569939133a3bd0a02c112931766aa6c
X-GitHub-Login: andersrh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tradingview/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/tradingview/package.nix b/pkgs/by-name/tr/tradingview/package.nix
index 3bfd80e3ac4f..506fb781ebd4 100644
--- a/pkgs/by-name/tr/tradingview/package.nix
+++ b/pkgs/by-name/tr/tradingview/package.nix
@@ -22,12 +22,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tradingview";
-  version = "2.8.1";
-  revision = "56";
+  version = "2.9.2";
+  revision = "59";
 
   src = fetchurl {
     url = "https://api.snapcraft.io/api/v1/snaps/download/nJdITJ6ZJxdvfu8Ch7n5kH5P99ClzBYV_${finalAttrs.revision}.snap";
-    hash = "sha256-cl1c/ZRHBW6qHYaVD7BiC0CaZMsXOLGCF7lP+oBVnpk=";
+    hash = "sha256-qGQZKl8h23H8npdIBeVw3aCZPZiCfPsawzQxUY31Ujs=";
   };
 
   nativeBuildInputs = [
