From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustic-rs: 0.5.4 -> 0.6.0 https://github.com/rustic-rs/rustic/releases/tag/v0.6.0
Date: Mon, 23 Oct 2023 15:21:57 +0000
Message-ID: <262961.patch.30a1244ec1c2@nixpkgs.nixlore.dev>
In-Reply-To: <262961@nixpkgs.nixlore.dev>
References: <262961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262961/commits/30a1244ec1c2d4e00b7d901a1c3838e1c134471a
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/backup/rustic-rs/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/backup/rustic-rs/default.nix b/pkgs/tools/backup/rustic-rs/default.nix
index 27b7c3541933..f70608aacd55 100644
--- a/pkgs/tools/backup/rustic-rs/default.nix
+++ b/pkgs/tools/backup/rustic-rs/default.nix
@@ -2,16 +2,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "rustic-rs";
-  version = "0.5.4";
+  version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "rustic-rs";
     repo = "rustic";
     rev = "refs/tags/v${version}";
-    hash = "sha256-LAOU2cnKb+TEWNiXJkpgqNxuU16g/Kc3swGIUc8t9x0=";
+    hash = "sha256-0LShGClMy9IIcrQlzwG9EGd0R64sPxdDklIK+K4Xqpw=";
   };
 
-  cargoHash = "sha256-OTIdl2x5m90rEwNBu3LL3rFQ0FVS3GDYU7gf8P7CTaQ=";
+  cargoHash = "sha256-LCvDUjVCX0iMR7hi5t6FtRxQoXWFRJYZuAzsv1taukY=";
 
   nativeBuildInputs = [ installShellFiles ];
 
