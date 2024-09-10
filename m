From: "Daniel Flanagan" <daniel@lyte.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/by-name/ji/jinja-lsp/package.nix
Date: Tue, 10 Sep 2024 19:09:12 +0000
Message-ID: <341074.patch.de6795e89398@nixpkgs.nixlore.dev>
In-Reply-To: <341074@nixpkgs.nixlore.dev>
References: <341074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341074/commits/de6795e89398bcdfedc2c2051ea2ca01856f1d47
X-GitHub-Login: lytedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Arne Keller <2012gdwu+github@posteo.de>
---
 pkgs/by-name/ji/jinja-lsp/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ji/jinja-lsp/package.nix b/pkgs/by-name/ji/jinja-lsp/package.nix
index 47366ba19fba..8838384ee323 100644
--- a/pkgs/by-name/ji/jinja-lsp/package.nix
+++ b/pkgs/by-name/ji/jinja-lsp/package.nix
@@ -16,7 +16,8 @@ rustPlatform.buildRustPackage rec {
   cargoHash = "sha256-vMoDbUDImDp+DPjS0rfJD9hYUa79bKsDUyAhAZvEyxA=";
 
   meta = with lib; {
-    description = "jinja-lsp enhances minijinja development experience by providing Helix/Nvim users with advanced features such as autocomplete, syntax highlighting, hover, goto definition, code actions and linting.";
+    description = "Language server for Jinja";
+    longDescription = "jinja-lsp enhances minijinja development experience by providing Helix/Nvim users with advanced features such as autocomplete, syntax highlighting, hover, goto definition, code actions and linting.";
     homepage = "https://github.com/uros-5/jinja-lsp";
     changelog = "https://github.com/uros-5/jinja-lsp/releases";
     license = licenses.mit;
