From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.appthreat-vulnerability-db: modernize
Date: Sat, 18 Nov 2023 05:55:06 +0000
Message-ID: <268240.patch.b0e5a7ee17ed@nixpkgs.nixlore.dev>
In-Reply-To: <268240@nixpkgs.nixlore.dev>
References: <268240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268240/commits/b0e5a7ee17ed4ae357fea0ffc05dc6cfb309d6b9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/appthreat-vulnerability-db/default.nix       | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/appthreat-vulnerability-db/default.nix b/pkgs/development/python-modules/appthreat-vulnerability-db/default.nix
index 70c9ec3e08c7..463518ef2f98 100644
--- a/pkgs/development/python-modules/appthreat-vulnerability-db/default.nix
+++ b/pkgs/development/python-modules/appthreat-vulnerability-db/default.nix
@@ -18,7 +18,7 @@
 buildPythonPackage rec {
   pname = "appthreat-vulnerability-db";
   version = "5.5.3";
-  format = "pyproject";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
