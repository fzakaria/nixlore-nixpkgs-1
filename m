From: "a-kenji" <aks.kenji@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] desed: improve description
Date: Sat, 19 Oct 2024 14:46:24 +0000
Message-ID: <349799.patch.e2d685814792@nixpkgs.nixlore.dev>
In-Reply-To: <349799@nixpkgs.nixlore.dev>
References: <349799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349799/commits/e2d6858147926918ccf124e3a5b24311e37ea330
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/desed/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/de/desed/package.nix b/pkgs/by-name/de/desed/package.nix
index 321123acb0ee..b8f2934f7314 100644
--- a/pkgs/by-name/de/desed/package.nix
+++ b/pkgs/by-name/de/desed/package.nix
@@ -19,7 +19,7 @@ rustPlatform.buildRustPackage rec {
 
   meta = {
     changelog = "https://github.com/SoptikHa2/desed/releases/tag/v${version}";
-    description = "Debugger for Sed: demystify and debug your sed scripts, from comfort of your terminal. ";
+    description = "Debugger for Sed: demystify and debug your sed scripts, from comfort of your terminal";
     homepage = "https://github.com/SoptikHa2/desed";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ vinylen ];
