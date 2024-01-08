From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.flow-record: refactor
Date: Mon, 08 Jan 2024 22:14:02 +0000
Message-ID: <279698.patch.52ac53673ee4@nixpkgs.nixlore.dev>
In-Reply-To: <279698@nixpkgs.nixlore.dev>
References: <279698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279698/commits/52ac53673ee4ddbe34fdb1eb13a118a9ba82f190
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flow-record/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/flow-record/default.nix b/pkgs/development/python-modules/flow-record/default.nix
index 4397570b3669..f52dee034d57 100644
--- a/pkgs/development/python-modules/flow-record/default.nix
+++ b/pkgs/development/python-modules/flow-record/default.nix
@@ -16,7 +16,7 @@
 buildPythonPackage rec {
   pname = "flow-record";
   version = "3.14";
-  format = "pyproject";
+  pyproject = true;
 
   disabled = pythonOlder "3.8";
 
