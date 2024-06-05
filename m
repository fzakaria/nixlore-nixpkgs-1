From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/37] wyoming-satellite: relax wyoming constriant
Date: Wed, 05 Jun 2024 21:54:23 +0000
Message-ID: <317573.patch.95726af3eb48@nixpkgs.nixlore.dev>
In-Reply-To: <317573@nixpkgs.nixlore.dev>
References: <317573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317573/commits/95726af3eb484a393fe3fad58f05603a70981abb
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wy/wyoming-satellite/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/wy/wyoming-satellite/package.nix b/pkgs/by-name/wy/wyoming-satellite/package.nix
index 45c0ff03eeb1..cb34afc5b2f1 100644
--- a/pkgs/by-name/wy/wyoming-satellite/package.nix
+++ b/pkgs/by-name/wy/wyoming-satellite/package.nix
@@ -21,6 +21,7 @@ python3Packages.buildPythonApplication rec {
   ];
 
   pythonRelaxDeps = [
+    "wyoming"
     "zeroconf"
   ];
 
