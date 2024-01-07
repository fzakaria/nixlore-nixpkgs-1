From: "Vonfry" <mail@vonfry.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] fcitx5: 5.1.5 -> 5.1.6
Date: Sun, 07 Jan 2024 04:22:10 +0000
Message-ID: <279288.patch.cce8ee0ee2c7@nixpkgs.nixlore.dev>
In-Reply-To: <279288@nixpkgs.nixlore.dev>
References: <279288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279288/commits/cce8ee0ee2c7043a1b32e601f9eda921602d99c7
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fcitx/fcitx5/compare/5.1.5...5.1.6
---
 pkgs/tools/inputmethods/fcitx5/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/inputmethods/fcitx5/default.nix b/pkgs/tools/inputmethods/fcitx5/default.nix
index cedbb1b9f22d..39935fd373bb 100644
--- a/pkgs/tools/inputmethods/fcitx5/default.nix
+++ b/pkgs/tools/inputmethods/fcitx5/default.nix
@@ -20,7 +20,7 @@
 , enchant
 , gdk-pixbuf
 , libGL
-, libevent
+, libuv
 , libuuid
 , libselinux
 , libXdmcp
@@ -45,13 +45,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "fcitx5";
-  version = "5.1.5";
+  version = "5.1.6";
 
   src = fetchFromGitHub {
     owner = "fcitx";
     repo = pname;
     rev = version;
-    hash = "sha256-HclPnxeDtWzlyOEXKgTrypiHVJezuUCBhfUW+9ytPVg=";
+    hash = "sha256-UZr+Ee8oNSKTv0zzuhVKDzjNaai9QaFHYMpAqzcbwrE=";
   };
 
   prePatch = ''
@@ -80,7 +80,7 @@ stdenv.mkDerivation rec {
     wayland-protocols
     json_c
     libGL
-    libevent
+    libuv
     libuuid
     libselinux
     libsepol
