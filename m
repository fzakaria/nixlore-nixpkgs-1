From: "Jan Kremer" <79042825+jukremer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update pkgs/by-name/pr/prettier-plugin-go-template/package.nix
Date: Sun, 07 Jul 2024 16:42:13 +0000
Message-ID: <325309.patch.aaf4ff508b0e@nixpkgs.nixlore.dev>
In-Reply-To: <325309@nixpkgs.nixlore.dev>
References: <325309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325309/commits/aaf4ff508b0e97e30edc8700153728751a889980
X-GitHub-Login: jukremer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Weijia Wang <9713184+wegank@users.noreply.github.com>
---
 pkgs/by-name/pr/prettier-plugin-go-template/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pr/prettier-plugin-go-template/package.nix b/pkgs/by-name/pr/prettier-plugin-go-template/package.nix
index f1c75040da41..162c343e7ef5 100644
--- a/pkgs/by-name/pr/prettier-plugin-go-template/package.nix
+++ b/pkgs/by-name/pr/prettier-plugin-go-template/package.nix
@@ -6,6 +6,7 @@
 
 buildNpmPackage rec {
   pname = "prettier-plugin-go-template";
+  version = "0-unstable-2023-07-26";
 
   src = fetchFromGitHub {
     owner = "NiklasPor";
