From: "Amelia Hamilton" <AmeliaHamilton@outlook.com.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] correcting hash
Date: Tue, 22 Oct 2024 11:41:33 +0000
Message-ID: <350465.patch.e71d564cbfba@nixpkgs.nixlore.dev>
In-Reply-To: <350465@nixpkgs.nixlore.dev>
References: <350465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350465/commits/e71d564cbfba2a5ae80cba862e3465ca8ba73fcf
X-GitHub-Login: OnMoGa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/surrealdb/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/su/surrealdb/package.nix b/pkgs/by-name/su/surrealdb/package.nix
index 7adc783ec2ee..0438f517acec 100644
--- a/pkgs/by-name/su/surrealdb/package.nix
+++ b/pkgs/by-name/su/surrealdb/package.nix
@@ -22,7 +22,7 @@ rustPlatform.buildRustPackage rec {
     owner = "surrealdb";
     repo = "surrealdb";
     rev = "v${version}";
-    hash = "";
+    hash = "sha256-5OH+E6zfmhg70c1RYQqhVqaJgeC3i6L5KfAyK6q9yw8=";
   };
 
   cargoHash = "sha256-B+x+xEcwHqoYMolAuMQzSiO/QA1FiBGO3eis9kgN1S4=";
