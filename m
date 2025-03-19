From: "beeb" <703631+beeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lintspec: 0.4.0 -> 0.4.1
Date: Wed, 19 Mar 2025 07:16:43 +0000
Message-ID: <391204.patch.50880d7b60d1@nixpkgs.nixlore.dev>
In-Reply-To: <391204@nixpkgs.nixlore.dev>
References: <391204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391204/commits/50880d7b60d11817c40e86b31b94d7a7af9ea144
X-GitHub-Login: beeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lintspec/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/lintspec/package.nix b/pkgs/by-name/li/lintspec/package.nix
index 852324d43a29..778c4bb874b9 100644
--- a/pkgs/by-name/li/lintspec/package.nix
+++ b/pkgs/by-name/li/lintspec/package.nix
@@ -6,17 +6,17 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "lintspec";
-  version = "0.4.0";
+  version = "0.4.1";
 
   src = fetchFromGitHub {
     owner = "beeb";
     repo = "lintspec";
     tag = "v${version}";
-    hash = "sha256-QLD2eGuMiNh4qlzGPJOS2VbwpNCQ8+l3qKj2hDNe1oA=";
+    hash = "sha256-3+E0y3WxyjvIeIaAVhjXoBnS4+THv6L4Dj4LvpRYkog=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-EECQpihj+N8TmbSLtheyRo/ZtuTvyLT32D0mVPRR2FI=";
+  cargoHash = "sha256-TIGNToVqzRUV3/5RpbYpuMrefntft9qasCjOxmpE3lc=";
 
   meta = {
     description = "Blazingly fast linter for NatSpec comments in Solidity code";
