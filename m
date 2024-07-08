From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] hexchat: fix build
Date: Mon, 08 Jul 2024 21:20:17 +0000
Message-ID: <325649.patch.f9a3561deaef@nixpkgs.nixlore.dev>
In-Reply-To: <325649@nixpkgs.nixlore.dev>
References: <325649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325649/commits/f9a3561deaef7fcf96a9dd512028aab13bb31a98
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/irc/hexchat/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/irc/hexchat/default.nix b/pkgs/applications/networking/irc/hexchat/default.nix
index 4aafcc272638..1c23d07ee97b 100644
--- a/pkgs/applications/networking/irc/hexchat/default.nix
+++ b/pkgs/applications/networking/irc/hexchat/default.nix
@@ -22,6 +22,7 @@ stdenv.mkDerivation rec {
     gtk2 lua perl python3Packages.python python3Packages.cffi pciutils dbus-glib libcanberra-gtk2 libproxy
     libnotify openssl desktop-file-utils
     isocodes
+    python3Packages.setuptools
   ];
 
   #hexchat and hexchat-text loads enchant spell checking library at run time and so it needs to have route to the path
