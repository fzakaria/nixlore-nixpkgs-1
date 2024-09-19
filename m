From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.aiohasupervisor: 0.1.0b0 -> 0.1.0b1
Date: Thu, 19 Sep 2024 21:47:58 +0000
Message-ID: <343132.patch.9f6d52319c20@nixpkgs.nixlore.dev>
In-Reply-To: <343132@nixpkgs.nixlore.dev>
References: <343132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343132/commits/9f6d52319c206a4e319aee79aba97c197afa9405
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiohasupervisor/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/aiohasupervisor/default.nix b/pkgs/development/python-modules/aiohasupervisor/default.nix
index 89c706c578cf..04755463bf61 100644
--- a/pkgs/development/python-modules/aiohasupervisor/default.nix
+++ b/pkgs/development/python-modules/aiohasupervisor/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage rec {
   pname = "aiohasupervisor";
-  version = "0.1.0b0";
+  version = "0.1.0b1";
   pyproject = true;
 
   disabled = pythonOlder "3.12";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-ocvNDLZ6h4PincCHhZfKEsIvQH0LScAsY3zrfDsXWHI=";
+    hash = "sha256-INpyN5jdXOzTC6t18PvbkbDM7n4Y4rejb08UfyJyFSk=";
   };
 
   postPatch = ''
@@ -57,7 +57,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Client for Home Assistant Supervisor";
-    homepage = "https://pypi.org/project/aiohasupervisor/";
+    homepage = "https://github.com/home-assistant-libs/python-supervisor-client";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
   };
