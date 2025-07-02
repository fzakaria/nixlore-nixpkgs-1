From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-bitcoin-exporter: 0.7.0 -> 0.8.0
Date: Wed, 02 Jul 2025 23:05:59 +0000
Message-ID: <421931.patch.97a7f81b4dcb@nixpkgs.nixlore.dev>
In-Reply-To: <421931@nixpkgs.nixlore.dev>
References: <421931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421931/commits/97a7f81b4dcbfb84f6d9a9f97c3c18e1920f7dbd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/prometheus/bitcoin-exporter.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/monitoring/prometheus/bitcoin-exporter.nix b/pkgs/servers/monitoring/prometheus/bitcoin-exporter.nix
index 6740df977e4e..c535ac607933 100644
--- a/pkgs/servers/monitoring/prometheus/bitcoin-exporter.nix
+++ b/pkgs/servers/monitoring/prometheus/bitcoin-exporter.nix
@@ -6,15 +6,15 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "bitcoin-prometheus-exporter";
-  version = "0.7.0";
+  version = "0.8.0";
 
   format = "other";
 
   src = fetchFromGitHub {
     owner = "jvstein";
     repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-ZWr+bBNnRYzqjatOJ4jYGzvTyfheceY2UDvG4Juvo5I=";
+    tag = "v${version}";
+    sha256 = "sha256-UTH7m50GGVVUm2ogO0LcVGC1y4FGccOfSPiebXwXoNE=";
   };
 
   # Copying bitcoind-monitor.py is enough.
