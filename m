From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slipshow: add license
Date: Thu, 26 Jun 2025 17:34:42 +0000
Message-ID: <420290.patch.e89df2ebf028@nixpkgs.nixlore.dev>
In-Reply-To: <420290@nixpkgs.nixlore.dev>
References: <420290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420290/commits/e89df2ebf02857d0cc2613df84f3f7a4e1483187
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/sl/slipshow/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sl/slipshow/package.nix b/pkgs/by-name/sl/slipshow/package.nix
index 293df9709d9f..4e27e5f73f0f 100644
--- a/pkgs/by-name/sl/slipshow/package.nix
+++ b/pkgs/by-name/sl/slipshow/package.nix
@@ -54,6 +54,7 @@ ocamlPackages.buildDunePackage rec {
   meta = {
     description = "Engine for displaying slips, the next-gen version of slides";
     homepage = "https://slipshow.readthedocs.io/en/latest/index.html";
+    license = lib.licenses.gpl3Only;
     downloadPage = "https://github.com/panglesd/slipshow";
     maintainers = [ lib.maintainers.ethancedwards8 ];
     teams = [ lib.teams.ngi ];
