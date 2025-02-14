From: "KongJianGhost" <1293345338@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] 0.28.0 -> 0.29.0
Date: Fri, 14 Feb 2025 16:04:44 +0000
Message-ID: <382085.patch.bbfe1e492d04@nixpkgs.nixlore.dev>
In-Reply-To: <382085@nixpkgs.nixlore.dev>
References: <382085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382085/commits/bbfe1e492d04e9bb8905335403ba2f0b989ea9b0
X-GitHub-Login: KongJian520
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/miniserve/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/miniserve/package.nix b/pkgs/by-name/mi/miniserve/package.nix
index d85fd90783b0..274dfe2e084b 100644
--- a/pkgs/by-name/mi/miniserve/package.nix
+++ b/pkgs/by-name/mi/miniserve/package.nix
@@ -10,7 +10,7 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "miniserve";
-  version = "0.28.0";
+  version = "0.29.0";
 
   src = fetchFromGitHub {
     owner = "svenstaro";
@@ -20,7 +20,7 @@ rustPlatform.buildRustPackage rec {
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-SosRbtk5gBcOVropy+HVFFmLLexu29GjchC6zFweiYw=";
+  cargoHash = "sha256-BIBAj57mgMca7mrPFLMKP+yBhLJhNQ4I5mqSRaKxqjA=";
 
   nativeBuildInputs = [
     installShellFiles
