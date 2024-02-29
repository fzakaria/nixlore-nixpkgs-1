From: "Victor Aremu" <me@victorare.mu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] roon-server: 2.0-1272 -> 2.0-1368
Date: Thu, 29 Feb 2024 06:01:04 +0000
Message-ID: <292253.patch.021c7904a705@nixpkgs.nixlore.dev>
In-Reply-To: <292253@nixpkgs.nixlore.dev>
References: <292253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292253/commits/021c7904a705e5c0c0ddc6c17289b94699e30c72
X-GitHub-Login: ahkohd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/roon-server/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/roon-server/default.nix b/pkgs/servers/roon-server/default.nix
index 767eb9e3631d..75971d63f2c5 100644
--- a/pkgs/servers/roon-server/default.nix
+++ b/pkgs/servers/roon-server/default.nix
@@ -15,7 +15,7 @@
 , stdenv
 }:
 let
-  version = "2.0-1272";
+  version = "2.0-1368";
   urlVersion = builtins.replaceStrings [ "." "-" ] [ "00" "0" ] version;
 in
 stdenv.mkDerivation {
