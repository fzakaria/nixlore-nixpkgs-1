From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] weechat-unwrapped: fix changelog url
Date: Sat, 19 Apr 2025 23:59:48 +0000
Message-ID: <400201.patch.b91177860594@nixpkgs.nixlore.dev>
In-Reply-To: <400201@nixpkgs.nixlore.dev>
References: <400201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400201/commits/b911778605949c28a3b35004bf96448c24c0be3c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The changelog on the homepage cannot be computed since it contains the
release date now. The GitHub releases contain the same information, so
we're good.
---
 pkgs/applications/networking/irc/weechat/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/irc/weechat/default.nix b/pkgs/applications/networking/irc/weechat/default.nix
index af9d0de67b40..1682d7d0a36c 100644
--- a/pkgs/applications/networking/irc/weechat/default.nix
+++ b/pkgs/applications/networking/irc/weechat/default.nix
@@ -188,7 +188,7 @@ stdenv.mkDerivation rec {
 
   meta = {
     homepage = "https://weechat.org/";
-    changelog = "https://weechat.org/files/doc/weechat/ChangeLog-${version}.html";
+    changelog = "https://github.com/weechat/weechat/releases/tag/v${version}";
     description = "Fast, light and extensible chat client";
     longDescription = ''
       You can find more documentation as to how to customize this package
