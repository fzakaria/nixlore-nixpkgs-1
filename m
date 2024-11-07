From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.ttp-templates: 0.3.6 -> 0.3.7
Date: Thu, 07 Nov 2024 15:53:51 +0000
Message-ID: <354255.patch.5a919f979447@nixpkgs.nixlore.dev>
In-Reply-To: <354255@nixpkgs.nixlore.dev>
References: <354255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354255/commits/5a919f979447220f10544058fe6242fa298d7e52
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ttp-templates/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ttp-templates/default.nix b/pkgs/development/python-modules/ttp-templates/default.nix
index e22190ff82d9..b4297f30fb97 100644
--- a/pkgs/development/python-modules/ttp-templates/default.nix
+++ b/pkgs/development/python-modules/ttp-templates/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage rec {
   pname = "ttp-templates";
-  version = "0.3.6";
+  version = "0.3.7";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
