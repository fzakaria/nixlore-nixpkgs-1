From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.requests-gssapi: add missing semicolon
Date: Sun, 11 Feb 2024 16:03:43 +0000
Message-ID: <288070.patch.88409e950fac@nixpkgs.nixlore.dev>
In-Reply-To: <288070@nixpkgs.nixlore.dev>
References: <288070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288070/commits/88409e950fac0f375f33cb717d2b15ccfe56fa15
X-GitHub-Login: JaviMerino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/requests-gssapi/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/requests-gssapi/default.nix b/pkgs/development/python-modules/requests-gssapi/default.nix
index 2cb07568fd98..ac762c7c20b3 100644
--- a/pkgs/development/python-modules/requests-gssapi/default.nix
+++ b/pkgs/development/python-modules/requests-gssapi/default.nix
@@ -40,7 +40,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "A GSSAPI authentication handler for python-requests";
     homepage = "https://github.com/pythongssapi/requests-gssapi";
-    changelog = "https://github.com/pythongssapi/requests-gssapi/blob/v${version}/HISTORY.rst"
+    changelog = "https://github.com/pythongssapi/requests-gssapi/blob/v${version}/HISTORY.rst";
     license = licenses.isc;
     maintainers = with maintainers; [ javimerino ];
   };
