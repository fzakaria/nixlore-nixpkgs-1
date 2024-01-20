From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.datadog: refactor
Date: Sat, 20 Jan 2024 01:05:08 +0000
Message-ID: <282188.patch.56666dfffdf1@nixpkgs.nixlore.dev>
In-Reply-To: <282188@nixpkgs.nixlore.dev>
References: <282188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282188/commits/56666dfffdf116fde73d84f5a89df5fc6c3d23a8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/datadog/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/datadog/default.nix b/pkgs/development/python-modules/datadog/default.nix
index ffcb24c85d9b..1375dd7e780a 100644
--- a/pkgs/development/python-modules/datadog/default.nix
+++ b/pkgs/development/python-modules/datadog/default.nix
@@ -17,7 +17,7 @@
 buildPythonPackage rec {
   pname = "datadog";
   version = "0.48.0";
-  format = "pyproject";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
