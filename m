From: "Antoine Sauzeau" <antoine.sauzeau3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yara-x: 0.15.0 -> 1.1.0
Date: Sun, 15 Jun 2025 20:29:51 +0000
Message-ID: <417052.patch.978400d03e26@nixpkgs.nixlore.dev>
In-Reply-To: <417052@nixpkgs.nixlore.dev>
References: <417052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417052/commits/978400d03e2693395cfd28abbb9b86a93b1efe5c
X-GitHub-Login: asauzeau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Antoine Sauzeau <antoine.sauzeau3@gmail.com>
---
 pkgs/by-name/ya/yara-x/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yara-x/package.nix b/pkgs/by-name/ya/yara-x/package.nix
index ec042170ae7a..e28da855d2fc 100644
--- a/pkgs/by-name/ya/yara-x/package.nix
+++ b/pkgs/by-name/ya/yara-x/package.nix
@@ -12,17 +12,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "yara-x";
-  version = "0.15.0";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "VirusTotal";
     repo = "yara-x";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fbuh/SMfOygnuvG9zTZqem4oLaS+5uXScXPhU3aVDjM=";
+    hash = "sha256-E1JDTfI3DbVEhXvPF6nRm1YqJuNJqFv+eOQ/AUtSVNM=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-+dPIujaxDJ7JrtNvX4VjGHFmgtCb1BJpFQL4c3E1/GY=";
+  cargoHash = "sha256-kDMZw9dYftXffpG7hczJcmBLQJoZv53KMLRNZKiWsBs=";
 
   nativeBuildInputs = [
     installShellFiles
