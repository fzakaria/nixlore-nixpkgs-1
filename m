From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] keycloak: set mainProgram
Date: Sun, 21 Jul 2024 19:54:54 +0000
Message-ID: <328977.patch.65fe592e8ff9@nixpkgs.nixlore.dev>
In-Reply-To: <328977@nixpkgs.nixlore.dev>
References: <328977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328977/commits/65fe592e8ff98696aad5caeb4a4ab8211c361e7c
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keycloak/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ke/keycloak/package.nix b/pkgs/by-name/ke/keycloak/package.nix
index bc97af7d3fae..57a76dbb5fed 100644
--- a/pkgs/by-name/ke/keycloak/package.nix
+++ b/pkgs/by-name/ke/keycloak/package.nix
@@ -85,6 +85,7 @@ in stdenv.mkDerivation rec {
     license = licenses.asl20;
     platforms = jre.meta.platforms;
     maintainers = with maintainers; [ ngerstle talyz nickcao ];
+    mainProgram = "kc.sh";
   };
 
 }
