From: "Amelia Hamilton" <AmeliaHamilton@outlook.com.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] bumping surrealdb version
Date: Tue, 22 Oct 2024 11:41:32 +0000
Message-ID: <350465.patch.6d9b11591857@nixpkgs.nixlore.dev>
In-Reply-To: <350465@nixpkgs.nixlore.dev>
References: <350465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350465/commits/6d9b11591857c10efb35d096c532cea37f52ba84
X-GitHub-Login: OnMoGa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/surrealdb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/su/surrealdb/package.nix b/pkgs/by-name/su/surrealdb/package.nix
index 79c859684449..7adc783ec2ee 100644
--- a/pkgs/by-name/su/surrealdb/package.nix
+++ b/pkgs/by-name/su/surrealdb/package.nix
@@ -16,13 +16,13 @@ let
 in
 rustPlatform.buildRustPackage rec {
   pname = "surrealdb";
-  version = "1.3.1";
+  version = "2.0.4";
 
   src = fetchFromGitHub {
     owner = "surrealdb";
     repo = "surrealdb";
     rev = "v${version}";
-    hash = "sha256-dnfgU7nTX3vvqN9Mox6USRfpFdEI/dAOKIVZ2Jd4t9o=";
+    hash = "";
   };
 
   cargoHash = "sha256-B+x+xEcwHqoYMolAuMQzSiO/QA1FiBGO3eis9kgN1S4=";
