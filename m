From: =?utf-8?q?Joaqu=C3=ADn_Tri=C3=B1anes?= <hi@joaquint.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nushellPlugins.net: consistent naming
Date: Sun, 20 Oct 2024 23:44:44 +0000
Message-ID: <350114.patch.a33965600a4d@nixpkgs.nixlore.dev>
In-Reply-To: <350114@nixpkgs.nixlore.dev>
References: <350114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350114/commits/a33965600a4d58ba10e4060fdcd86792e2047e3a
X-GitHub-Login: JoaquinTrinanes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/nushell/plugins/net.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/shells/nushell/plugins/net.nix b/pkgs/shells/nushell/plugins/net.nix
index f0af1af66081..755285e5509b 100644
--- a/pkgs/shells/nushell/plugins/net.nix
+++ b/pkgs/shells/nushell/plugins/net.nix
@@ -9,7 +9,7 @@
 }:
 
 rustPlatform.buildRustPackage rec {
-  pname = "nu-plugin-net";
+  pname = "nushell_plugin_net";
   version = "1.8.0";
 
   src = fetchFromGitHub {
