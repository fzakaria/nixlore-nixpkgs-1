From: "Mike cm" <mikecmcleod@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update maintainer
Date: Mon, 13 Nov 2023 15:30:45 +0000
Message-ID: <267236.patch.7307524663ee@nixpkgs.nixlore.dev>
In-Reply-To: <267236@nixpkgs.nixlore.dev>
References: <267236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267236/commits/7307524663ee1c15b08c34765e25ef7a630d732f
X-GitHub-Login: MaxwellDupre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyperf/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyperf/default.nix b/pkgs/development/python-modules/pyperf/default.nix
index 3342ab818c4e..fdc8761b69e0 100644
--- a/pkgs/development/python-modules/pyperf/default.nix
+++ b/pkgs/development/python-modules/pyperf/default.nix
@@ -37,6 +37,6 @@ buildPythonPackage rec {
     description = "Python module to generate and modify perf";
     homepage = "https://pyperf.readthedocs.io/";
     license = licenses.mit;
-    maintainers = [ ];
+    maintainers = [ mikecm ];
   };
 }
\ No newline at end of file
