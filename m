From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/python-modules/types-lxml/default.nix
Date: Sat, 01 Feb 2025 22:07:11 +0000
Message-ID: <378668.patch.0dcadc52f067@nixpkgs.nixlore.dev>
In-Reply-To: <378668@nixpkgs.nixlore.dev>
References: <378668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378668/commits/0dcadc52f0673624186fd147147d11c811c5f463
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-lxml/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/types-lxml/default.nix b/pkgs/development/python-modules/types-lxml/default.nix
index e548f8abfdf4..df4ed0262b68 100644
--- a/pkgs/development/python-modules/types-lxml/default.nix
+++ b/pkgs/development/python-modules/types-lxml/default.nix
@@ -55,7 +55,8 @@ buildPythonPackage rec {
     rm -r tests/static
     mv tests/runtime/* tests/
     rmdir tests/runtime
-    substituteInPlace tests/conftest.py --replace-fail '"pytest-revealtype-injector",' "" \
+    substituteInPlace tests/conftest.py \
+      --replace-fail '"pytest-revealtype-injector",' "" \
       --replace-fail 'runtime.register_strategy' 'tests.register_strategy'
   '';
 
