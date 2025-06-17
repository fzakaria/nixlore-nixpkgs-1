From: "Angelo Delefortrie" <angelo.delefortrie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] swagger-typescript-api: add `meta.changelog`
Date: Tue, 17 Jun 2025 22:28:21 +0000
Message-ID: <417667.patch.7d34cc79d9ba@nixpkgs.nixlore.dev>
In-Reply-To: <417667@nixpkgs.nixlore.dev>
References: <417667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417667/commits/7d34cc79d9ba50b8a0e1eb753fa7de98b8e90853
X-GitHub-Login: angelodlfrtr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swagger-typescript-api/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sw/swagger-typescript-api/package.nix b/pkgs/by-name/sw/swagger-typescript-api/package.nix
index 61d1950a11ac..1d938377e6e6 100644
--- a/pkgs/by-name/sw/swagger-typescript-api/package.nix
+++ b/pkgs/by-name/sw/swagger-typescript-api/package.nix
@@ -60,6 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "swagger-typescript-api";
     description = "Generate TypeScript API client and definitions for fetch or axios from an OpenAPI specification";
     homepage = "https://github.com/acacode/swagger-typescript-api";
+    changelog = "https://github.com/acacode/swagger-typescript-api/blob/${version}/CHANGELOG.md";
     license = lib.licenses.mit;
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ angelodlfrtr ];
