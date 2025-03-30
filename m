From: "mr-bo-jangles" <mr-bo-jangles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Radarr 5.19.3.9730 -> 5.21.1.9799
Date: Sun, 30 Mar 2025 13:34:03 +0000
Message-ID: <394613.patch.a0ba84cd4cef@nixpkgs.nixlore.dev>
In-Reply-To: <394613@nixpkgs.nixlore.dev>
References: <394613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394613/commits/a0ba84cd4cefb3dab7b58527cc2fa3f86019ec37
X-GitHub-Login: mr-bo-jangles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/radarr/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/radarr/default.nix b/pkgs/servers/radarr/default.nix
index b1763f9c27fe..bbf390b14b51 100644
--- a/pkgs/servers/radarr/default.nix
+++ b/pkgs/servers/radarr/default.nix
@@ -18,7 +18,7 @@ let
 
 in stdenv.mkDerivation rec {
   pname = "radarr";
-  version = "5.19.3.9730";
+  version = "5.21.1.9799";
 
   src = fetchurl {
     url = "https://github.com/Radarr/Radarr/releases/download/v${version}/Radarr.master.${version}.${os}-core-${arch}.tar.gz";
