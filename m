From: "Aman9das" <39594914+Aman9das@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitwarden-menu: refactor
Date: Mon, 03 Jun 2024 14:32:32 +0000
Message-ID: <316932.patch.0541ecf38104@nixpkgs.nixlore.dev>
In-Reply-To: <316932@nixpkgs.nixlore.dev>
References: <316932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316932/commits/0541ecf38104477926574d7932c526b6625ace14
X-GitHub-Login: Aman9das
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/bitwarden-menu/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/bitwarden-menu/default.nix b/pkgs/applications/misc/bitwarden-menu/default.nix
index 4c6eb0f1686b..b1ea4d9e6690 100644
--- a/pkgs/applications/misc/bitwarden-menu/default.nix
+++ b/pkgs/applications/misc/bitwarden-menu/default.nix
@@ -9,7 +9,7 @@
 buildPythonApplication rec {
   pname = "bitwarden-menu";
   version = "0.4.3";
-  format = "pyproject";
+  pyproject = true;
 
   src = fetchPypi {
     pname = "bitwarden_menu";
