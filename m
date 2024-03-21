From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.lexilang: add changelog to meta
Date: Thu, 21 Mar 2024 00:35:49 +0000
Message-ID: <297584.patch.98370325f8e2@nixpkgs.nixlore.dev>
In-Reply-To: <297584@nixpkgs.nixlore.dev>
References: <297584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297584/commits/98370325f8e24df88e268bc0893516de1a53d467
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lexilang/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/lexilang/default.nix b/pkgs/development/python-modules/lexilang/default.nix
index 6e5fb1102f28..61ada49cdde4 100644
--- a/pkgs/development/python-modules/lexilang/default.nix
+++ b/pkgs/development/python-modules/lexilang/default.nix
@@ -35,6 +35,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Simple, fast dictionary-based language detector for short texts";
     homepage = "https://github.com/LibreTranslate/LexiLang";
+    changelog = "https://github.com/LibreTranslate/LexiLang/releases/tag/v${version}";
     license = licenses.agpl3Only;
     maintainers = with maintainers; [ izorkin ];
   };
