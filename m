From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lastversion: 3.5.0 -> 3.5.7
Date: Thu, 06 Mar 2025 19:43:28 +0000
Message-ID: <387701.patch.58cbaece2ff0@nixpkgs.nixlore.dev>
In-Reply-To: <387701@nixpkgs.nixlore.dev>
References: <387701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387701/commits/58cbaece2ff01cc818b51fdd85d5024d00aabced
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lastversion/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/lastversion/default.nix b/pkgs/development/python-modules/lastversion/default.nix
index 8e5e2d28d876..48d3b15ff000 100644
--- a/pkgs/development/python-modules/lastversion/default.nix
+++ b/pkgs/development/python-modules/lastversion/default.nix
@@ -23,7 +23,7 @@
 
 buildPythonPackage rec {
   pname = "lastversion";
-  version = "3.5.0";
+  version = "3.5.7";
   pyproject = true;
 
   disabled = pythonOlder "3.6";
@@ -31,8 +31,8 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "dvershinin";
     repo = "lastversion";
-    rev = "v${version}";
-    hash = "sha256-SeDLpMP8cF6CC3qJ6V8dLErl6ihpnl4lHeBkp7jtQgI=";
+    tag = "v${version}";
+    hash = "sha256-z3QrtnhIgXLVyaDNm0XqaVqZb05K3pq8mbweTpphdBQ=";
   };
 
   build-system = [ setuptools ];
@@ -78,7 +78,7 @@ buildPythonPackage rec {
   meta = {
     description = "Find the latest release version of an arbitrary project";
     homepage = "https://github.com/dvershinin/lastversion";
-    changelog = "https://github.com/dvershinin/lastversion/blob/${src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/dvershinin/lastversion/blob/${src.tag}/CHANGELOG.md";
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [ ShamrockLee ];
     mainProgram = "lastversion";
