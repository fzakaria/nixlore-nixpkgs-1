From: "Ashish SHUKLA" <ashish.is@lostca.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] weechat-unwrapped: 4.5.1 -> 4.6.2
Date: Fri, 28 Mar 2025 10:12:13 +0000
Message-ID: <393951.patch.557a26984bb9@nixpkgs.nixlore.dev>
In-Reply-To: <393951@nixpkgs.nixlore.dev>
References: <393951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393951/commits/557a26984bb98b5146bcf77a2721a8adae09de9a
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/weechat/weechat/releases/tag/v4.5.2
Changelog: https://github.com/weechat/weechat/releases/tag/v4.6.0
Changelog: https://github.com/weechat/weechat/releases/tag/v4.6.1
Changelog: https://github.com/weechat/weechat/releases/tag/v4.6.2
---
 pkgs/applications/networking/irc/weechat/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/irc/weechat/default.nix b/pkgs/applications/networking/irc/weechat/default.nix
index 199b238ab388..ad2924c082e6 100644
--- a/pkgs/applications/networking/irc/weechat/default.nix
+++ b/pkgs/applications/networking/irc/weechat/default.nix
@@ -100,14 +100,14 @@ let
 in
 assert lib.all (p: p.enabled -> !(builtins.elem null p.buildInputs)) plugins;
 stdenv.mkDerivation rec {
-  version = "4.5.1";
+  version = "4.6.2";
   pname = "weechat";
 
   hardeningEnable = [ "pie" ];
 
   src = fetchurl {
     url = "https://weechat.org/files/src/weechat-${version}.tar.xz";
-    hash = "sha256-Z8FDx7xw5om56obfZ0yan/PPRMzJzf8hvmpWHV6vxSg=";
+    hash = "sha256-D6AkKhgRb+J/dG27giEhgF2mu129QHUNQsYzBuSJZig=";
   };
 
   # Why is this needed? https://github.com/weechat/weechat/issues/2031
