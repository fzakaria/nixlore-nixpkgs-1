From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hickory-dns: 0.25.0-alpha.4 -> 0.24.4
Date: Sat, 21 Dec 2024 09:33:44 +0000
Message-ID: <367051.patch.ea7731283915@nixpkgs.nixlore.dev>
In-Reply-To: <367051@nixpkgs.nixlore.dev>
References: <367051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367051/commits/ea77312839150898e23b13d82fa85462584caaea
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/hickory-dns/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hi/hickory-dns/package.nix b/pkgs/by-name/hi/hickory-dns/package.nix
index 1e243b12a868..8edebf710363 100644
--- a/pkgs/by-name/hi/hickory-dns/package.nix
+++ b/pkgs/by-name/hi/hickory-dns/package.nix
@@ -9,17 +9,17 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "hickory-dns";
-  version = "0.25.0-alpha.4";
+  version = "0.24.4";
 
   src = fetchFromGitHub {
     owner = "hickory-dns";
     repo = "hickory-dns";
     tag = "v${version}";
-    hash = "sha256-yLhTQIu9C1ikm0TtoEPLSt7ZWqJXn4YE2Lrx38sSJtE=";
+    hash = "sha256-lfYo3YFgFoKM+ailq5ljSZ3NC+wRpjropaJ/rDRhajA=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-HQit/1umI6+3O9m/Lrsykb72EtLbgM9HXbiMhXU/dr0=";
+  cargoHash = "sha256-1S3tGvNYF//ztPdPENP8i1mCXY+UN7b904cq8WP/Anw=";
 
   buildInputs = [ openssl ];
   nativeBuildInputs = [ pkg-config ];
