From: "Anders Rytter Hansen" <andersrh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tradingview: 2.9.2 -> 2.9.3
Date: Mon, 21 Oct 2024 19:43:37 +0000
Message-ID: <350320.patch.6385bdec771c@nixpkgs.nixlore.dev>
In-Reply-To: <350320@nixpkgs.nixlore.dev>
References: <350320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350320/commits/6385bdec771c306af6a0679216f159adac4ed5c1
X-GitHub-Login: andersrh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tradingview/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/tradingview/package.nix b/pkgs/by-name/tr/tradingview/package.nix
index 506fb781ebd4..9c7fb11aa345 100644
--- a/pkgs/by-name/tr/tradingview/package.nix
+++ b/pkgs/by-name/tr/tradingview/package.nix
@@ -22,12 +22,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tradingview";
-  version = "2.9.2";
-  revision = "59";
+  version = "2.9.3";
+  revision = "60";
 
   src = fetchurl {
     url = "https://api.snapcraft.io/api/v1/snaps/download/nJdITJ6ZJxdvfu8Ch7n5kH5P99ClzBYV_${finalAttrs.revision}.snap";
-    hash = "sha256-qGQZKl8h23H8npdIBeVw3aCZPZiCfPsawzQxUY31Ujs=";
+    hash = "sha256-Oa3YfmXDiqKxEMJloTu6ihJ6LKoz2XwQ0su1KrlSaYo=";
   };
 
   nativeBuildInputs = [
