From: "schrobingus" <brent.monning.jr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] macmon: 0.5.1 -> 0.6.0
Date: Sat, 29 Mar 2025 20:52:55 +0000
Message-ID: <394428.patch.28f7cd41aa5a@nixpkgs.nixlore.dev>
In-Reply-To: <394428@nixpkgs.nixlore.dev>
References: <394428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394428/commits/28f7cd41aa5ad3b0d97fc97de6d299b5e699a238
X-GitHub-Login: schrobingus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/macmon/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/macmon/package.nix b/pkgs/by-name/ma/macmon/package.nix
index 156571b9f306..628a7f7030af 100644
--- a/pkgs/by-name/ma/macmon/package.nix
+++ b/pkgs/by-name/ma/macmon/package.nix
@@ -6,17 +6,17 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "macmon";
-  version = "0.5.1";
+  version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "vladkens";
     repo = "macmon";
     tag = "v${version}";
-    hash = "sha256-Uc+UjlCeG7W++l7d/3tSkIVbUi8IbNn3A5fqyshG+xE=";
+    hash = "sha256-aPCMKSWS3klTy4qvqi/Vft4nH95/eyXrN4CGkyS7OHc=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-erKN6wR/W48QF1FbUkzjo6xaN1GVbAelruzxf4NS07o=";
+  cargoHash = "sha256-stSfXxQorNrktwOryqQ4TyT9Zqhyq9I9bntt07B1YBs=";
 
   meta = {
     homepage = "https://github.com/vladkens/macmon";
