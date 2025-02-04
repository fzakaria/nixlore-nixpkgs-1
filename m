From: "Spy" <spy@cosmics.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] fix imports part 2
Date: Tue, 04 Feb 2025 03:27:33 +0000
Message-ID: <379249.patch.2f9a01112c9d@nixpkgs.nixlore.dev>
In-Reply-To: <379249@nixpkgs.nixlore.dev>
References: <379249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379249/commits/2f9a01112c9d662ed059af30b5768440f41b532a
X-GitHub-Login: supercoolspy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/choreo/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ch/choreo/package.nix b/pkgs/by-name/ch/choreo/package.nix
index a35f788dba2e..a25c4bafa8bd 100644
--- a/pkgs/by-name/ch/choreo/package.nix
+++ b/pkgs/by-name/ch/choreo/package.nix
@@ -39,7 +39,7 @@ rustPlatform.buildRustPackage rec {
     [
       cargo-tauri_1.hook
 
-      nodejs_22
+      nodejs
       pnpm_9.configHook
 
       pkg-config
