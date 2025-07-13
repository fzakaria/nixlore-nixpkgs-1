From: "GKHWB" <kingdomg@tuta.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jellyfin-tui:1.2.2->1.2.3
Date: Sun, 13 Jul 2025 00:13:18 +0000
Message-ID: <424707.patch.64dbdc773ce2@nixpkgs.nixlore.dev>
In-Reply-To: <424707@nixpkgs.nixlore.dev>
References: <424707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424707/commits/64dbdc773ce21fc70afc800d58eefc517d184e16
X-GitHub-Login: GKHWB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jellyfin-tui/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/je/jellyfin-tui/package.nix b/pkgs/by-name/je/jellyfin-tui/package.nix
index a9e9de15e9ab..1ac509621df1 100644
--- a/pkgs/by-name/je/jellyfin-tui/package.nix
+++ b/pkgs/by-name/je/jellyfin-tui/package.nix
@@ -13,17 +13,17 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "jellyfin-tui";
-  version = "1.2.2";
+  version = "1.2.3";
 
   src = fetchFromGitHub {
     owner = "dhonus";
     repo = "jellyfin-tui";
     tag = "v${version}";
-    hash = "sha256-ECMZ8sWzX/aZK0N8zGz5dMCndVVxwkZW/qSvmHu+87Q=";
+    hash = "sha256-gT6Zs32BhSfwH+JjwJcY9wK7WrqGuaWP+q/2rF8gp4M=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-rOKgaEDfOZfVuwMnp81Kd/mq0o0SkQD2lVNLubUq1HQ=";
+  cargoHash = "sha256-U298pYDYzaRdU5w3FWHMkgaCT15aUTZITroVcEJ1Q0w=";
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
