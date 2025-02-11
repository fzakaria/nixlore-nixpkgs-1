From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] python3Packages.macaroonbakery: use pythonRelaxDeps
Date: Tue, 11 Feb 2025 17:30:40 +0000
Message-ID: <381233.patch.c292ac957383@nixpkgs.nixlore.dev>
In-Reply-To: <381233@nixpkgs.nixlore.dev>
References: <381233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381233/commits/c292ac9573833322d71a790b901775a52feb769d
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/macaroonbakery/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/macaroonbakery/default.nix b/pkgs/development/python-modules/macaroonbakery/default.nix
index f1598d432e1b..110bdc0ffd20 100644
--- a/pkgs/development/python-modules/macaroonbakery/default.nix
+++ b/pkgs/development/python-modules/macaroonbakery/default.nix
@@ -44,6 +44,8 @@ buildPythonPackage rec {
     requests
   ];
 
+  pythonRelaxDeps = true;
+
   pythonImportsCheck = [ "macaroonbakery" ];
 
   nativeCheckInputs = [
