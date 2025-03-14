From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dbus-glib: 0.112 -> 0.114
Date: Fri, 14 Mar 2025 12:41:58 +0000
Message-ID: <389802.patch.0f034b29b0bf@nixpkgs.nixlore.dev>
In-Reply-To: <389802@nixpkgs.nixlore.dev>
References: <389802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389802/commits/0f034b29b0bf851e175a8a0faa0f93f712d4b1da
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/db/dbus-glib/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/db/dbus-glib/package.nix b/pkgs/by-name/db/dbus-glib/package.nix
index 291c5c069661..e5e4854aadbd 100644
--- a/pkgs/by-name/db/dbus-glib/package.nix
+++ b/pkgs/by-name/db/dbus-glib/package.nix
@@ -13,11 +13,11 @@
 
 stdenv.mkDerivation rec {
   pname = "dbus-glib";
-  version = "0.112";
+  version = "0.114";
 
   src = fetchurl {
     url = "${meta.homepage}/releases/dbus-glib/dbus-glib-${version}.tar.gz";
-    sha256 = "sha256-fVUNzN/NKG4ziVUBgp7Zce62XGFOc6rbSgiu73GbFDo=";
+    sha256 = "sha256-wJxcCFsqDjkbjufXg6HWP+RE6WcXzBgU1htej8KCenw=";
   };
 
   outputs = [
