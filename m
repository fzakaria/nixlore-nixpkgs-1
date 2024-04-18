From: "Martin" <git@binarious.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] nodePackages.pnpm: 9.0.2 -> 9.1.0
Date: Thu, 18 Apr 2024 10:39:59 +0000
Message-ID: <305026.patch.e5b13aaad1a0@nixpkgs.nixlore.dev>
In-Reply-To: <305026@nixpkgs.nixlore.dev>
References: <305026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305026/commits/e5b13aaad1a0d7d8702d0e934b85d58158c41119
X-GitHub-Login: binarious
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/node-packages/node-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
index 2e1979bae7d4..67570b45080c 100644
--- a/pkgs/development/node-packages/node-packages.nix
+++ b/pkgs/development/node-packages/node-packages.nix
@@ -89931,10 +89931,10 @@ in
   pnpm = nodeEnv.buildNodePackage {
     name = "pnpm";
     packageName = "pnpm";
-    version = "9.0.2";
+    version = "9.1.0";
     src = fetchurl {
-      url = "https://registry.npmjs.org/pnpm/-/pnpm-9.0.2.tgz";
-      sha512 = "i+3zHeQnBbl/+JMwu+F3lUrVcDqS+olL4PtNRbXfq1miH2WoQZrRyugt0W+sLUGow0N3XoDv59q22AsECNsv1g==";
+      url = "https://registry.npmjs.org/pnpm/-/pnpm-9.1.0.tgz";
+      sha512 = "Z/WHmRapKT5c8FnCOFPVcb6vT3U8cH9AyyK+1fsVeMaq07bEEHzLO6CzW+AD62IaFkcayDbIe+tT+dVLtGEnJA==";
     };
     buildInputs = globalBuildInputs;
     meta = {
