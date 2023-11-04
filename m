From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python311Packages.python-docs-theme: add changelog to meta
Date: Sat, 04 Nov 2023 03:44:01 +0000
Message-ID: <265377.patch.04a686d5bde1@nixpkgs.nixlore.dev>
In-Reply-To: <265377@nixpkgs.nixlore.dev>
References: <265377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265377/commits/04a686d5bde123e3ab7d66c2ddc79fe45392fd46
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-docs-theme/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/python-docs-theme/default.nix b/pkgs/development/python-modules/python-docs-theme/default.nix
index 322cd38947a5..8eb32ed32557 100644
--- a/pkgs/development/python-modules/python-docs-theme/default.nix
+++ b/pkgs/development/python-modules/python-docs-theme/default.nix
@@ -21,6 +21,7 @@ buildPythonPackage rec {
   meta = with lib; {
     homepage = "https://github.com/python/python-docs-theme";
     description = "Sphinx theme for CPython project";
+    changelog = "https://github.com/python/python-docs-theme/blob/${version}/CHANGELOG.rst";
     license = licenses.psfl;
     maintainers = with maintainers; [ kaction ];
   };
