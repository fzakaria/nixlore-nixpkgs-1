From: "Rob Crowe" <nobby.crowe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moon: 1.22.10 -> 1.23.1
Date: Sun, 31 Mar 2024 14:48:28 +0000
Message-ID: <300489.patch.a9c7eddbaed2@nixpkgs.nixlore.dev>
In-Reply-To: <300489@nixpkgs.nixlore.dev>
References: <300489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300489/commits/a9c7eddbaed2f7fa10c68b1aa2f97cf1a3a67954
X-GitHub-Login: rcrowe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/moon/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/build-managers/moon/default.nix b/pkgs/development/tools/build-managers/moon/default.nix
index 192c7944fcd6..b3ebb196deeb 100644
--- a/pkgs/development/tools/build-managers/moon/default.nix
+++ b/pkgs/development/tools/build-managers/moon/default.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "moon";
-  version = "1.22.10";
+  version = "1.23.1";
 
   src = fetchFromGitHub {
     owner = "moonrepo";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-BJ3Src412WS1uWt04OaRIjhtZt+8vh15Ve/+c2qZFdU=";
+    hash = "sha256-Tt319IIMVUChQoHJnL7v+4BKMvyx8l2TDi3PSPgEnDY=";
   };
 
-  cargoHash = "sha256-G/vZT/iOQtpr0gtT0pjRXIhhpPrjnR/kBg6fVAMuDB0=";
+  cargoHash = "sha256-jIj0Seug46WlDCKJge9on9E2QFlK2OMtANUqTyyKTcI=";
 
   env = {
     RUSTFLAGS = "-C strip=symbols";
