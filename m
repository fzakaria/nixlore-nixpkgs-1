From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python312Packages.uncertainties: update meta.homepage
Date: Mon, 21 Apr 2025 23:17:41 +0000
Message-ID: <400685.patch.de9e4cced34b@nixpkgs.nixlore.dev>
In-Reply-To: <400685@nixpkgs.nixlore.dev>
References: <400685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400685/commits/de9e4cced34b11fdffe30353812f6171f857222b
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/uncertainties/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/uncertainties/default.nix b/pkgs/development/python-modules/uncertainties/default.nix
index e9215ad54f83..89b03edc4b9d 100644
--- a/pkgs/development/python-modules/uncertainties/default.nix
+++ b/pkgs/development/python-modules/uncertainties/default.nix
@@ -40,7 +40,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "uncertainties" ];
 
   meta = {
-    homepage = "https://pythonhosted.org/uncertainties/";
+    homepage = "https://uncertainties.readthedocs.io/";
     description = "Transparent calculations with uncertainties on the quantities involved (aka error propagation)";
     maintainers = with lib.maintainers; [
       rnhmjoj
