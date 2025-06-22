From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.djoser: correct dependencies
Date: Sun, 22 Jun 2025 04:17:50 +0000
Message-ID: <418910.patch.6d61f4e5bea9@nixpkgs.nixlore.dev>
In-Reply-To: <418910@nixpkgs.nixlore.dev>
References: <418910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418910/commits/6d61f4e5bea9e88f8b84cd862ffcbe84cefb80e1
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/djoser/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/djoser/default.nix b/pkgs/development/python-modules/djoser/default.nix
index f0f9669cc046..18d6700be7ef 100644
--- a/pkgs/development/python-modules/djoser/default.nix
+++ b/pkgs/development/python-modules/djoser/default.nix
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     hash = "sha256-xPhf7FiJSq5bHfAU5RKbobgnsRh/6cLcXP6vfrLdzJA=";
   };
 
-  buildInputs = [
+  dependencies = [
     django
     djangorestframework-simplejwt
     social-auth-app-django
