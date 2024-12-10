From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keycloak: 26.0.6 -> 26.0.7
Date: Tue, 10 Dec 2024 04:07:02 +0000
Message-ID: <363814.patch.aa57ca305b6e@nixpkgs.nixlore.dev>
In-Reply-To: <363814@nixpkgs.nixlore.dev>
References: <363814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363814/commits/aa57ca305b6eacda953e7064a5f85058cb775cc6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/keycloak/keycloak/compare/26.0.6...26.0.7
Upgrading: https://www.keycloak.org/docs/latest/upgrading/index.html#migrating-to-26-0-7
(cherry picked from commit 2c1b30762bda29c16002758485879f6713bfead9)
---
 pkgs/by-name/ke/keycloak/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ke/keycloak/package.nix b/pkgs/by-name/ke/keycloak/package.nix
index a4dcae4dfc24..dbda52736c8d 100644
--- a/pkgs/by-name/ke/keycloak/package.nix
+++ b/pkgs/by-name/ke/keycloak/package.nix
@@ -18,11 +18,11 @@ let
   '';
 in stdenv.mkDerivation rec {
   pname = "keycloak";
-  version = "26.0.6";
+  version = "26.0.7";
 
   src = fetchzip {
     url = "https://github.com/keycloak/keycloak/releases/download/${version}/keycloak-${version}.zip";
-    hash = "sha256-c5f2fxba2VlgRG1kPluWmHgZsokj3MTiZM96lul9GV8=";
+    hash = "sha256-yIv9gAjCfzjWDLZHQbgGEjhMefY1idzZTEbqVyXjFdw=";
   };
 
   nativeBuildInputs = [ makeWrapper jre ];
