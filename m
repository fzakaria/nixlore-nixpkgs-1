From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.comicon: 1.2.0 -> 1.2.1
Date: Wed, 04 Dec 2024 19:59:47 +0000
Message-ID: <361860.patch.093a8945a9cd@nixpkgs.nixlore.dev>
In-Reply-To: <361860@nixpkgs.nixlore.dev>
References: <361860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361860/commits/093a8945a9cd1e8cdeffd8938186c6947aadf5ea
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/comicon/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/comicon/default.nix b/pkgs/development/python-modules/comicon/default.nix
index 78ecc0715c81..1aaf781d3b9a 100644
--- a/pkgs/development/python-modules/comicon/default.nix
+++ b/pkgs/development/python-modules/comicon/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "comicon";
-  version = "1.2.0";
+  version = "1.2.1";
   pyproject = true;
   disabled = pythonOlder "3.10";
 
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "potatoeggy";
     repo = "comicon";
     rev = "refs/tags/v${version}";
-    hash = "sha256-oiEzZRgyG/RQCo2zSTqwlOhkwz76lSImR0ZtSlIUp4Y=";
+    hash = "sha256-FvAgcpYvUTTE24jJB2ZxSNcNjAIyUBa3BaysjWXurtg=";
   };
 
   nativeBuildInputs = [
