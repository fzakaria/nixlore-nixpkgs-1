From: "Calliope" <30454698+c4lliope@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [upgrade] zoxide -> 0.9.7
Date: Fri, 28 Feb 2025 02:03:26 +0000
Message-ID: <385698.patch.a31d0c139b6d@nixpkgs.nixlore.dev>
In-Reply-To: <385698@nixpkgs.nixlore.dev>
References: <385698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385698/commits/a31d0c139b6d9d58caa4e37232faac1fff0bd54a
X-GitHub-Login: c4lliope
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

repairs an issue in code produced by `zoxide init nushell`.
see https://github.com/ajeetdsouza/zoxide/releases/tag/v0.9.7
---
 pkgs/by-name/zo/zoxide/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zo/zoxide/package.nix b/pkgs/by-name/zo/zoxide/package.nix
index 786a7f1848a8..fb2bf3237123 100644
--- a/pkgs/by-name/zo/zoxide/package.nix
+++ b/pkgs/by-name/zo/zoxide/package.nix
@@ -11,13 +11,13 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "zoxide";
-  version = "0.9.6";
+  version = "0.9.7";
 
   src = fetchFromGitHub {
     owner = "ajeetdsouza";
     repo = "zoxide";
     tag = "v${version}";
-    hash = "sha256-3XC5K4OlituoFMPN9yJkYi+tkH6M0KK5jVAGdr/GLd0=";
+    hash = "sha256-+QZpLMlHOZdbKLFYOUOIRZHvIsbMDdstj9oGzyEGVxk=";
   };
 
   nativeBuildInputs = [ installShellFiles ];
