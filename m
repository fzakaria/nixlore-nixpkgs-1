From: "x71c9" <108585118+x71c9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Update pkgs/by-name/at/atar/package.nix
Date: Sun, 29 Jun 2025 10:32:21 +0000
Message-ID: <420955.patch.8f32dbdfd028@nixpkgs.nixlore.dev>
In-Reply-To: <420955@nixpkgs.nixlore.dev>
References: <420955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420955/commits/8f32dbdfd028668e9a3fd6b03e4f5cf7d5c2846b
X-GitHub-Login: x71c9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/at/atar/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/at/atar/package.nix b/pkgs/by-name/at/atar/package.nix
index dbeeb9de4189..5900987239b5 100644
--- a/pkgs/by-name/at/atar/package.nix
+++ b/pkgs/by-name/at/atar/package.nix
@@ -19,7 +19,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-6q+0YQeY38tVQdnJw3x80binLw4dLQNGNMX0PH/+KjA=";
 
-  nativeInstallCheckInputs = [ lib.versionCheckHook ];
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
 
   meta = {
     description = "Ephemeral Terraform runner that applies a configuration on start, displays output variables, and automatically destroys all resources on exit or failure";
