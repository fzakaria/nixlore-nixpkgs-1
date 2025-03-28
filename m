From: "Adam Rizkalla" <adam@saronic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] update humility to 2025-02-25
Date: Fri, 28 Mar 2025 20:53:35 +0000
Message-ID: <394104.patch.c0bdc4aaa699@nixpkgs.nixlore.dev>
In-Reply-To: <394104@nixpkgs.nixlore.dev>
References: <394104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394104/commits/c0bdc4aaa699d49c9b47ce13bcded483a94cbb8f
X-GitHub-Login: ARizzo35
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Adam Rizkalla <adam@saronic.com>
---
 pkgs/development/tools/rust/humility/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/rust/humility/default.nix b/pkgs/development/tools/rust/humility/default.nix
index 1589167991d8..666234fbe129 100644
--- a/pkgs/development/tools/rust/humility/default.nix
+++ b/pkgs/development/tools/rust/humility/default.nix
@@ -12,7 +12,7 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "humility";
-  version = "unstable-2023-11-08";
+  version = "unstable-2025-02-25";
 
   nativeBuildInputs = [
     pkg-config
@@ -30,12 +30,12 @@ rustPlatform.buildRustPackage rec {
   src = fetchFromGitHub {
     owner = "oxidecomputer";
     repo = pname;
-    rev = "67d932edde8b32c11e5d6356a54e97d65f7b9b2b";
-    sha256 = "sha256-3EVNlOAVfx/wUFn83VBKs1N5PanS4jVADUPlhCIok5M=";
+    rev = "4e9b9f9efb455d62b44345b7c8659dcd962c73da";
+    sha256 = "sha256-BzLduU2Wu4UhmgDvvuCEXsABO/jPC7AjptDW8/zePEk=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-wuXlm6a0hz5E7lOQXlkjHTkD9tqU670uEBM6Gk4o+/Q=";
+  cargoHash = "sha256-GZkHPoDKiqTVwRAWXXbELXC1I/KRO+9sshY8/rGbA4A=";
 
   meta = with lib; {
     description = "Debugger for Hubris";
