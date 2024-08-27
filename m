From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/15] zeek: swig -> swig4
Date: Tue, 27 Aug 2024 01:12:18 +0000
Message-ID: <337609.patch.d23b8bbe2216@nixpkgs.nixlore.dev>
In-Reply-To: <337609@nixpkgs.nixlore.dev>
References: <337609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337609/commits/d23b8bbe2216b948e027993d249eec3fed08db00
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/ids/zeek/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/ids/zeek/default.nix b/pkgs/applications/networking/ids/zeek/default.nix
index e1ac462330c2..4375cd547aca 100644
--- a/pkgs/applications/networking/ids/zeek/default.nix
+++ b/pkgs/applications/networking/ids/zeek/default.nix
@@ -14,7 +14,7 @@
 , libmaxminddb
 , gperftools
 , python3
-, swig
+, swig4
 , gettext
 , coreutils
 , ncurses
@@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
     file
     flex
     python
-    swig
+    swig4
   ];
 
   buildInputs = [
