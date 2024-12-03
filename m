From: "Kourtni Marshall" <kourtni.marshall@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cypress: 13.13.2 -> 13.16.0 https://docs.cypress.io/app/references/changelog#13-16-0
Date: Tue, 03 Dec 2024 08:29:37 +0000
Message-ID: <361372.patch.0d2ed4048dce@nixpkgs.nixlore.dev>
In-Reply-To: <361372@nixpkgs.nixlore.dev>
References: <361372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361372/commits/0d2ed4048dce978b41271ca98db584fa480555b1
X-GitHub-Login: kourtni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/cypress/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/web/cypress/default.nix b/pkgs/development/web/cypress/default.nix
index 1cd212b84227..a4d981d67cfd 100644
--- a/pkgs/development/web/cypress/default.nix
+++ b/pkgs/development/web/cypress/default.nix
@@ -39,7 +39,7 @@ let
   inherit (binary) platform hash;
 in stdenv.mkDerivation rec {
   pname = "cypress";
-  version = "13.13.2";
+  version = "13.16.0";
 
   src = fetchzip {
     url = "https://cdn.cypress.io/desktop/${version}/${platform}/cypress.zip";
