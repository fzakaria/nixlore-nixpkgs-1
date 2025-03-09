From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] matrix-authentication-service: fix vendor hash
Date: Sun, 09 Mar 2025 13:16:52 +0000
Message-ID: <388433.patch.105058a6c802@nixpkgs.nixlore.dev>
In-Reply-To: <388433@nixpkgs.nixlore.dev>
References: <388433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388433/commits/105058a6c802668c28d903a6acef47c66e716e88
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 71dd32f75b6650077fd619e83e803c3ae32a3695)
---
 pkgs/by-name/ma/matrix-authentication-service/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/matrix-authentication-service/package.nix b/pkgs/by-name/ma/matrix-authentication-service/package.nix
index 0a5aa54dde97..eb790d062825 100644
--- a/pkgs/by-name/ma/matrix-authentication-service/package.nix
+++ b/pkgs/by-name/ma/matrix-authentication-service/package.nix
@@ -26,7 +26,7 @@ rustPlatform.buildRustPackage rec {
     hash = "sha256-rFex6stw++xNrcCYnYn3N0HrUQd91DAw9QU0R2MUzyQ=";
   };
 
-  cargoHash = "sha256-iUAdVnIeBxURqEmqom8MTMLuNnggDxoeVHVlNN8dyJ0=";
+  cargoHash = "sha256-0RqCgIiH7O4bAuzy1To0+8wfvZWnZ8irZNSCthaKqAk=";
 
   npmDeps = fetchNpmDeps {
     name = "${pname}-${version}-npm-deps";
