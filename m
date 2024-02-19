From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.tplink-omada-client: refactor
Date: Mon, 19 Feb 2024 01:41:29 +0000
Message-ID: <289884.patch.5deda288bedd@nixpkgs.nixlore.dev>
In-Reply-To: <289884@nixpkgs.nixlore.dev>
References: <289884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289884/commits/5deda288bedda45452dcbc1807c2e65edadecd91
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tplink-omada-client/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/tplink-omada-client/default.nix b/pkgs/development/python-modules/tplink-omada-client/default.nix
index f86bfe0e12b2..d71d2c86194f 100644
--- a/pkgs/development/python-modules/tplink-omada-client/default.nix
+++ b/pkgs/development/python-modules/tplink-omada-client/default.nix
@@ -11,7 +11,7 @@
 buildPythonPackage rec {
   pname = "tplink-omada-client";
   version = "1.3.11";
-  format = "pyproject";
+  pyproject = true;
 
   disabled = pythonOlder "3.9";
 
