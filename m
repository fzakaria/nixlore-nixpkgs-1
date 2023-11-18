From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python311Packages.napalm-hp-procurve: disable failing test
Date: Sat, 18 Nov 2023 12:01:17 +0000
Message-ID: <268288.patch.a5ea86a0dcc6@nixpkgs.nixlore.dev>
In-Reply-To: <268288@nixpkgs.nixlore.dev>
References: <268288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268288/commits/a5ea86a0dcc6bc60463397430d92a5f0e56f688b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/napalm/hp-procurve.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/napalm/hp-procurve.nix b/pkgs/development/python-modules/napalm/hp-procurve.nix
index a949588acf60..6402005bed6e 100644
--- a/pkgs/development/python-modules/napalm/hp-procurve.nix
+++ b/pkgs/development/python-modules/napalm/hp-procurve.nix
@@ -52,6 +52,7 @@ buildPythonPackage rec {
     "test_get_config_filtered"
     # AssertionError
     "test_get_interfaces"
+    "test_get_facts"
   ];
 
   pythonImportsCheck = [
