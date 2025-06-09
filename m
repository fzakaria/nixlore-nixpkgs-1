From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.cogapp: add meta.changelog
Date: Mon, 09 Jun 2025 11:51:47 +0000
Message-ID: <415283.patch.0d1278141379@nixpkgs.nixlore.dev>
In-Reply-To: <415283@nixpkgs.nixlore.dev>
References: <415283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415283/commits/0d127814137924dfaa47a3631c2c0afb47bf747c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cogapp/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/cogapp/default.nix b/pkgs/development/python-modules/cogapp/default.nix
index 275db00dea5c..6824e486355d 100644
--- a/pkgs/development/python-modules/cogapp/default.nix
+++ b/pkgs/development/python-modules/cogapp/default.nix
@@ -25,6 +25,7 @@ buildPythonPackage rec {
   meta = {
     description = "Code generator for executing Python snippets in source files";
     homepage = "https://nedbatchelder.com/code/cog";
+    changelog = "https://github.com/nedbat/cog/blob/v${version}/CHANGELOG.rst";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ lovek323 ];
   };
