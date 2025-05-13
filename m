From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.aioxmpp: update homepage
Date: Tue, 13 May 2025 19:33:58 +0000
Message-ID: <406835.patch.3eb017cca69c@nixpkgs.nixlore.dev>
In-Reply-To: <406835@nixpkgs.nixlore.dev>
References: <406835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406835/commits/3eb017cca69c40453d236a7b56a5dd312724cade
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioxmpp/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/aioxmpp/default.nix b/pkgs/development/python-modules/aioxmpp/default.nix
index 3e063468a8c2..d535db4cd727 100644
--- a/pkgs/development/python-modules/aioxmpp/default.nix
+++ b/pkgs/development/python-modules/aioxmpp/default.nix
@@ -5,7 +5,7 @@
   babel,
   buildPythonPackage,
   dnspython,
-  fetchFromGitHub,
+  fetchFromGitea,
   lxml,
   multidict,
   pyasn1-modules,
@@ -27,8 +27,9 @@ buildPythonPackage rec {
 
   disabled = pythonOlder "3.7";
 
-  src = fetchFromGitHub {
-    owner = "horazont";
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "jssfr";
     repo = "aioxmpp";
     tag = "v${version}";
     hash = "sha256-bQPKEM5eKhFI3Kx3U1espdxqjnG4yUgOXmYCrd98PDo=";
@@ -94,8 +95,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "Pure-python XMPP library for asyncio";
-    homepage = "https://github.com/horazont/aioxmpp";
-    changelog = "https://github.com/horazont/aioxmpp/blob/${src.rev}/docs/api/changelog.rst";
+    homepage = "https://codeberg.org/jssfr/aioxmpp";
+    changelog = "https://codeberg.org/jssfr/aioxmpp/blob/${src.rev}/docs/api/changelog.rst";
     license = lib.licenses.lgpl3Plus;
     maintainers = with lib.maintainers; [ dotlambda ];
   };
