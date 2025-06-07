From: "Mutsuha Asada" <me@momee.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ocamlPackages.benchmark: 1.6 -> 1.7 Changelog: https://github.com/Chris00/ocaml-benchmark/releases/tag/v1.7 Diff: https://github.com/Chris00/ocaml-benchmark/compare/1.6...v1.7
Date: Sat, 07 Jun 2025 07:10:48 +0000
Message-ID: <414669.patch.49501b942229@nixpkgs.nixlore.dev>
In-Reply-To: <414669@nixpkgs.nixlore.dev>
References: <414669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414669/commits/49501b9422292b72c3fe5cff2c8ec9f4e177c4d6
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/benchmark/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/ocaml-modules/benchmark/default.nix b/pkgs/development/ocaml-modules/benchmark/default.nix
index c7a590773b39..dad8643722f3 100644
--- a/pkgs/development/ocaml-modules/benchmark/default.nix
+++ b/pkgs/development/ocaml-modules/benchmark/default.nix
@@ -6,16 +6,16 @@
 
 buildDunePackage rec {
   pname = "benchmark";
-  version = "1.6";
+  version = "1.7";
 
   src = fetchurl {
-    url = "https://github.com/Chris00/ocaml-benchmark/releases/download/${version}/benchmark-${version}.tbz";
-    hash = "sha256-Mw19cYya/MEy52PVRYE/B6TnqCWw5tEz9CUrUfKAnPA=";
+    url = "https://github.com/Chris00/ocaml-benchmark/releases/download/v${version}/benchmark-${version}.tbz";
+    hash = "sha256-Aij7vJzamNWQfjLeGgENlIp6Il8+Wc9hsahr4eDGs68=";
   };
 
   meta = {
     homepage = "https://github.com/Chris00/ocaml-benchmark";
     description = "Benchmark running times of code";
-    license = lib.licenses.lgpl21;
+    license = lib.licenses.lgpl3;
   };
 }
