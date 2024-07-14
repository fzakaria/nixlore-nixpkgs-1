From: "antares" <antares@alyr.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.python-telegram-bot: 21.3 -> 21.4
Date: Sun, 14 Jul 2024 09:29:41 +0000
Message-ID: <327061.patch.fe57dcab1f2b@nixpkgs.nixlore.dev>
In-Reply-To: <327061@nixpkgs.nixlore.dev>
References: <327061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327061/commits/fe57dcab1f2b55de90a175284f68f3bc6f672cb4
X-GitHub-Login: Antares0982
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-telegram-bot/default.nix         | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/python-telegram-bot/default.nix b/pkgs/development/python-modules/python-telegram-bot/default.nix
index 26df7c0567d9..7d7ebd0c1f4c 100644
--- a/pkgs/development/python-modules/python-telegram-bot/default.nix
+++ b/pkgs/development/python-modules/python-telegram-bot/default.nix
@@ -8,6 +8,7 @@
   cryptography,
   fetchFromGitHub,
   flaky,
+  hatchling,
   httpx,
   pytest-asyncio,
   pytest-timeout,
@@ -21,7 +22,7 @@
 
 buildPythonPackage rec {
   pname = "python-telegram-bot";
-  version = "21.3";
+  version = "21.4";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -30,10 +31,10 @@ buildPythonPackage rec {
     owner = "python-telegram-bot";
     repo = "python-telegram-bot";
     rev = "refs/tags/v${version}";
-    hash = "sha256-eyIRZkt1ea2L20ryogKrmSx/+xL2fhNXcf3vUnuS9vo=";
+    hash = "sha256-5raEejd8WH9JrFvMIy2AuMGK9O/FJ2rq9PeVqK+IMOU=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [ setuptools hatchling ];
 
   dependencies = [
     aiolimiter
