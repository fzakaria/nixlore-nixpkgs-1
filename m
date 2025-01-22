From: "Nelz" <nelz@blooket.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/19] nix-update provided hash
Date: Wed, 22 Jan 2025 00:20:19 +0000
Message-ID: <375685.patch.3b18c95bc823@nixpkgs.nixlore.dev>
In-Reply-To: <375685@nixpkgs.nixlore.dev>
References: <375685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375685/commits/3b18c95bc8234863f556e3b94bf07fd33f764be5
X-GitHub-Login: nelzblooket
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/pre-commit/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/pre-commit/package.nix b/pkgs/by-name/pr/pre-commit/package.nix
index 2b3fa538163e..1a0ab8a3dcd0 100644
--- a/pkgs/by-name/pr/pre-commit/package.nix
+++ b/pkgs/by-name/pr/pre-commit/package.nix
@@ -30,7 +30,7 @@ buildPythonApplication rec {
     owner = "pre-commit";
     repo = "pre-commit";
     tag = "v${version}";
-    hash = "sha256-XXXnzAxJOS7mabHmGYZ/VkDrpaZbqTJyETSCxq/OrGQ=";
+    hash = "sha256-prnJC86Dg5AYG9chAAJR7KhMlJzjnjNDJHn6OG7jQYY=";
   };
 
   patches = [
