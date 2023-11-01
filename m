From: "Bastien Riviere" <me@babariviere.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] air: 1.46.0 -> 1.49.0
Date: Wed, 01 Nov 2023 14:13:48 +0000
Message-ID: <264824.patch.7f9d454a92ab@nixpkgs.nixlore.dev>
In-Reply-To: <264824@nixpkgs.nixlore.dev>
References: <264824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264824/commits/7f9d454a92abaa48fadecde5d2b0fd679df4f1dd
X-GitHub-Login: babariviere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cosmtrek/air/compare/v1.46.0...v1.49.0
---
 pkgs/development/tools/air/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/air/default.nix b/pkgs/development/tools/air/default.nix
index 5c35251a9025..ce51efafdbad 100644
--- a/pkgs/development/tools/air/default.nix
+++ b/pkgs/development/tools/air/default.nix
@@ -2,13 +2,13 @@
 
 buildGoModule rec {
   pname = "air";
-  version = "1.46.0";
+  version = "1.49.0";
 
   src = fetchFromGitHub {
     owner = "cosmtrek";
     repo = "air";
     rev = "v${version}";
-    hash = "sha256-Y5tvCKpcqCkjUOs6awSE5giRKmtofhGypWN1pT7BEXU=";
+    hash = "sha256-6XQakQXGFMepX29KeiLlGM6EI8tiIfmKQuqZQXYNoto=";
   };
 
   vendorHash = "sha256-vyuXmQEjy5kPk9cKosHx0JZSZxstYtCNyfLIlRt2bnk=";
