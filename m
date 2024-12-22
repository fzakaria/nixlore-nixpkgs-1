From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python312Packages.webauthn: remove with lib
Date: Sun, 22 Dec 2024 21:04:16 +0000
Message-ID: <367457.patch.bc7b93349530@nixpkgs.nixlore.dev>
In-Reply-To: <367457@nixpkgs.nixlore.dev>
References: <367457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367457/commits/bc7b9334953070d10afce3b3468be69bb70cf667
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/webauthn/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/webauthn/default.nix b/pkgs/development/python-modules/webauthn/default.nix
index 476445e0d462..d2f57ee1e785 100644
--- a/pkgs/development/python-modules/webauthn/default.nix
+++ b/pkgs/development/python-modules/webauthn/default.nix
@@ -43,11 +43,11 @@ buildPythonPackage rec {
     #"test_throws_on_bad_root_cert"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Implementation of the WebAuthn API";
     homepage = "https://github.com/duo-labs/py_webauthn";
     changelog = "https://github.com/duo-labs/py_webauthn/blob/v${version}/CHANGELOG.md";
-    license = licenses.bsd3;
+    license = lib.licenses.bsd3;
     maintainers = [ ];
   };
 }
