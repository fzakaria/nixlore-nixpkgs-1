From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.cymem: update meta.changelog
Date: Wed, 11 Dec 2024 08:38:31 +0000
Message-ID: <364172.patch.e626888ad91b@nixpkgs.nixlore.dev>
In-Reply-To: <364172@nixpkgs.nixlore.dev>
References: <364172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364172/commits/e626888ad91be28c530dd717eb1c683212a2979b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cymem/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/cymem/default.nix b/pkgs/development/python-modules/cymem/default.nix
index b49cb89c7560..c5b35087b0e3 100644
--- a/pkgs/development/python-modules/cymem/default.nix
+++ b/pkgs/development/python-modules/cymem/default.nix
@@ -40,7 +40,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Cython memory pool for RAII-style memory management";
     homepage = "https://github.com/explosion/cymem";
-    changelog = "https://github.com/explosion/cymem/releases/tag/v${version}";
+    changelog = "https://github.com/explosion/cymem/releases/tag/release-v${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ nickcao ];
   };
