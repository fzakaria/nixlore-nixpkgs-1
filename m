From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.aiohttp-client-cache: 0.11.0 -> 0.11.1
Date: Sat, 14 Sep 2024 20:28:03 +0000
Message-ID: <341913.patch.2d176f8e6047@nixpkgs.nixlore.dev>
In-Reply-To: <341913@nixpkgs.nixlore.dev>
References: <341913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341913/commits/2d176f8e6047e20bf859feb1ae027d619fec81fa
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aiohttp-client-cache/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiohttp-client-cache/default.nix b/pkgs/development/python-modules/aiohttp-client-cache/default.nix
index 72ae35816ecb..1bfd4b79953b 100644
--- a/pkgs/development/python-modules/aiohttp-client-cache/default.nix
+++ b/pkgs/development/python-modules/aiohttp-client-cache/default.nix
@@ -11,11 +11,11 @@
 
 buildPythonPackage rec {
   pname = "aiohttp_client_cache";
-  version = "0.11.0";
+  version = "0.11.1";
   pyproject = true;
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-B2b/9O2gVJjHUlN0pYeBDcwsy3slaAnd5SroeQqEU+s=";
+    hash = "sha256-MuY60hAkD4Ik8+Encv5TrBAs8kx88Y3bhqy7n9+eS28=";
   };
   nativeBuildInputs = [ poetry-core ];
   propagatedBuildInputs = [
