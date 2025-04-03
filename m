From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] python313Packages.zwave-js-server-python: 0.61.0 -> 0.62.0
Date: Thu, 03 Apr 2025 21:35:21 +0000
Message-ID: <395862.patch.ddece3e6c33e@nixpkgs.nixlore.dev>
In-Reply-To: <395862@nixpkgs.nixlore.dev>
References: <395862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395862/commits/ddece3e6c33eed6c4be4a7e42678b26883004ef5
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/home-assistant-libs/zwave-js-server-python/compare/refs/tags/0.61.0...0.62.0

Changelog: https://github.com/home-assistant-libs/zwave-js-server-python/releases/tag/0.62.0
---
 .../python-modules/zwave-js-server-python/default.nix       | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/zwave-js-server-python/default.nix b/pkgs/development/python-modules/zwave-js-server-python/default.nix
index ad8fb97f4e1b..edb9c5aa450a 100644
--- a/pkgs/development/python-modules/zwave-js-server-python/default.nix
+++ b/pkgs/development/python-modules/zwave-js-server-python/default.nix
@@ -12,16 +12,16 @@
 
 buildPythonPackage rec {
   pname = "zwave-js-server-python";
-  version = "0.61.0";
+  version = "0.62.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.11";
+  disabled = pythonOlder "3.12";
 
   src = fetchFromGitHub {
     owner = "home-assistant-libs";
     repo = "zwave-js-server-python";
     tag = version;
-    hash = "sha256-bIo+Kggk8vQHtdey36WunhTR3x8nfySVaJOyZDzKXRk=";
+    hash = "sha256-V/YydWNSjZVvHeeDNMUTEtMQL6/oJvyXtTG/akELjEs=";
   };
 
   build-system = [ setuptools ];
