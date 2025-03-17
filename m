From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] matrix-authentication-service: fix vendor hash
Date: Mon, 17 Mar 2025 20:56:02 +0000
Message-ID: <390765.patch.105058a6c802@nixpkgs.nixlore.dev>
In-Reply-To: <390765@nixpkgs.nixlore.dev>
References: <390765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390765/commits/105058a6c802668c28d903a6acef47c66e716e88
X-GitHub-Login: StoppingBuck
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
