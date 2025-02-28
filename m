From: "David Flatz" <david@upcs.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] weechat: Expose dev output
Date: Fri, 28 Feb 2025 17:25:29 +0000
Message-ID: <385850.patch.b848c98debad@nixpkgs.nixlore.dev>
In-Reply-To: <385850@nixpkgs.nixlore.dev>
References: <385850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385850/commits/b848c98debad5066320eca2df6359d27d8c1f9fa
X-GitHub-Login: freshprince
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so that others can use weechat-plugin.h
---
 pkgs/applications/networking/irc/weechat/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/irc/weechat/default.nix b/pkgs/applications/networking/irc/weechat/default.nix
index 199b238ab388..b5bd6c548a31 100644
--- a/pkgs/applications/networking/irc/weechat/default.nix
+++ b/pkgs/applications/networking/irc/weechat/default.nix
@@ -115,6 +115,7 @@ stdenv.mkDerivation rec {
 
   outputs = [
     "out"
+    "dev"
     "man"
   ] ++ map (p: p.name) enabledPlugins;
 
