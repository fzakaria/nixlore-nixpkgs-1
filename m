From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python312Packages.uncertainties: add doronbehar to maintainers
Date: Mon, 21 Apr 2025 23:17:40 +0000
Message-ID: <400685.patch.dc339e4c0979@nixpkgs.nixlore.dev>
In-Reply-To: <400685@nixpkgs.nixlore.dev>
References: <400685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400685/commits/dc339e4c09795ed045b3881315c26976bd77563f
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/uncertainties/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/uncertainties/default.nix b/pkgs/development/python-modules/uncertainties/default.nix
index 7ca7d6954155..e9215ad54f83 100644
--- a/pkgs/development/python-modules/uncertainties/default.nix
+++ b/pkgs/development/python-modules/uncertainties/default.nix
@@ -42,7 +42,10 @@ buildPythonPackage rec {
   meta = {
     homepage = "https://pythonhosted.org/uncertainties/";
     description = "Transparent calculations with uncertainties on the quantities involved (aka error propagation)";
-    maintainers = with lib.maintainers; [ rnhmjoj ];
+    maintainers = with lib.maintainers; [
+      rnhmjoj
+      doronbehar
+    ];
     license = lib.licenses.bsd3;
   };
 }
