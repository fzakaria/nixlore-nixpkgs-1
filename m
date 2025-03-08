From: "Casey Link" <unnamedrambler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ocis-bin: 5.0.5 -> 7.1.0
Date: Sat, 08 Mar 2025 14:24:13 +0000
Message-ID: <388222.patch.ee4052bf3cd1@nixpkgs.nixlore.dev>
In-Reply-To: <388222@nixpkgs.nixlore.dev>
References: <388222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388222/commits/ee4052bf3cd1401c775702f5ad129c98375cab05
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/ocis-bin/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/oc/ocis-bin/package.nix b/pkgs/by-name/oc/ocis-bin/package.nix
index e853e40b35bc..c6d0da834eac 100644
--- a/pkgs/by-name/oc/ocis-bin/package.nix
+++ b/pkgs/by-name/oc/ocis-bin/package.nix
@@ -27,18 +27,18 @@ let
 
   hash =
     {
-      hash_386-linux = "sha256-4yEgg0Ve8tjNn2weH9d91tfRaU1TE569VvZLxzuzXsw=";
-      hash_amd64-linux = "sha256-YAIhtHv/cO4yFpkWoRNMf6t4+ifMtGPTcYu84ZMvfD4=";
-      hash_arm64-linux = "sha256-OdtT9NOhh0Fkk+8CDic0NWWbGflk3FcuKB60OycJU5E=";
-      hash_arm-linux = "sha256-foMsZ8Nq+Q5lqt2XZCDvQ+/sFM8/1/rPfogzsyrQHqs=";
-      hash_amd64-darwin = "sha256-6jaX9iqyqztykeXZX3YqwRV/silFiyfeB9gJyreAfF8=";
-      hash_arm64-darwin = "sha256-KJqMJct7YWocE4eVjMF36adqTIf7WcutZlG3QEoMhCI=";
+      hash_386-linux = "sha256-wWF1Zc0EnCPgtawToL29wNjhbvgv3PfuUA7ZcF43aP8=";
+      hash_amd64-linux = "sha256-IHqGUaGbJtCPMiepB5SAygr8YgzxoMDwENhT58Lctno=";
+      hash_arm64-linux = "sha256-AwZD8Lis/BMOtz4F+04Ey/Ufn/yGZD1JjlQxqceE+KE=";
+      hash_arm-linux = "sha256-xl2NYsWgiXglg+e9AjFPYaIiTnff7sKDBq9sBdF0vg4=";
+      hash_amd64-darwin = "sha256-8IRgaQ1nZeaNQqTISII3PQGyvQ6B21wh4tm+OUUvaZc=";
+      hash_arm64-darwin = "sha256-vA78uQYV/RwCW+YQKrHCJz6nxC6quwu72bnOdA0VR3c=";
     }
     ."hash_${arch}-${os}";
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "ocis-bin";
-  version = "5.0.5";
+  version = "7.1.0";
 
   src = fetchurl {
     url = "https://github.com/owncloud/ocis/releases/download/v${finalAttrs.version}/ocis-${finalAttrs.version}-${os}-${arch}";
