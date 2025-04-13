From: "Dalton Caron" <dpcaron99@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] Update pkgs/development/python-modules/python-coinmarketcap/default.nix
Date: Sun, 13 Apr 2025 23:27:35 +0000
Message-ID: <398465.patch.9dd7d430f493@nixpkgs.nixlore.dev>
In-Reply-To: <398465@nixpkgs.nixlore.dev>
References: <398465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398465/commits/9dd7d430f49371904ba1dd58fbc5cad9ee47f4c2
X-GitHub-Login: Dolphindalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: awwpotato <153149335+awwpotato@users.noreply.github.com>
---
 .../python-modules/python-coinmarketcap/default.nix         | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/python-coinmarketcap/default.nix b/pkgs/development/python-modules/python-coinmarketcap/default.nix
index 88d2e82db11f..b92998f50b04 100644
--- a/pkgs/development/python-modules/python-coinmarketcap/default.nix
+++ b/pkgs/development/python-modules/python-coinmarketcap/default.nix
@@ -26,10 +26,10 @@ buildPythonPackage rec {
     "coinmarketcapapi"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Python package to wrap the CoinMarketCap API";
     homepage = "https://github.com/rsz44/python-coinmarketcap";
-    license = with licenses; [ mit ];
-    maintainers = with maintainers; [ dolphindalt ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dolphindalt ];
   };
 }
