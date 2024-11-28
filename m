From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pdfium-binaries: 6858 -> 6872
Date: Thu, 28 Nov 2024 19:36:46 +0000
Message-ID: <359931.patch.a500e62313e2@nixpkgs.nixlore.dev>
In-Reply-To: <359931@nixpkgs.nixlore.dev>
References: <359931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359931/commits/a500e62313e261169329b4bf80d681b23bf627de
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdfium-binaries/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/pd/pdfium-binaries/package.nix b/pkgs/by-name/pd/pdfium-binaries/package.nix
index 4cf99e7c2e85..33896a852698 100644
--- a/pkgs/by-name/pd/pdfium-binaries/package.nix
+++ b/pkgs/by-name/pd/pdfium-binaries/package.nix
@@ -4,7 +4,7 @@
   stdenv,
 }:
 let
-  version = "6858";
+  version = "6872";
   src =
     let
       inherit (stdenv.hostPlatform) system;
@@ -16,10 +16,10 @@ let
         aarch64-darwin = "mac-arm64";
       };
       hash = selectSystem {
-        x86_64-linux = "sha256-8DrWkttbpt3DvGmtAlFpL+OJAjRAp4oBcX7njKv8cn8=";
-        aarch64-linux = "sha256-7VMvnLayxFh8BvH3A6B+MpWDAQwg1CMpDaQJJ5WGxfo=";
-        x86_64-darwin = "sha256-YO1id+aKx9G8zqVzW0bwRtB4hMr797MAwCWh349ClzU=";
-        aarch64-darwin = "sha256-c+QZTFa1iIMhmccGhzULHpgJyD+QAcJzhphyYTCp0LU=";
+        x86_64-linux = "sha256-JhAW1Ot4ncLiEz/Y83D/capJ+H46GybYnWHpMChX6F0=";
+        aarch64-linux = "sha256-/8o+v8fIXYK8N7xdC14/fWk3LOr13xyjadMXJgploek=";
+        x86_64-darwin = "sha256-nVu3JhvjnqhCpNDSBzzZA1PHbT2y5b+kEeu4ZPqgf4Q=";
+        aarch64-darwin = "sha256-IyoeuNno+Y8nLi1u9tjl75ZJiULrnKyShe3oaSY9GF4=";
       };
     in
     fetchzip {
