From: "iamanaws" <78835633+Iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] postman: add changelog
Date: Sun, 25 May 2025 17:09:14 +0000
Message-ID: <410860.patch.3d0a5f81ecdb@nixpkgs.nixlore.dev>
In-Reply-To: <410860@nixpkgs.nixlore.dev>
References: <410860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410860/commits/3d0a5f81ecdbac8e7a762f9f08e9856e19b84160
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/postman/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/po/postman/package.nix b/pkgs/by-name/po/postman/package.nix
index e174bf0c7d28..b763a0f08ef4 100644
--- a/pkgs/by-name/po/postman/package.nix
+++ b/pkgs/by-name/po/postman/package.nix
@@ -9,6 +9,9 @@ let
   version = "11.46.6";
   meta = with lib; {
     homepage = "https://www.getpostman.com";
+    changelog = "https://www.postman.com/release-notes/postman-app/#${
+      replaceStrings [ "." ] [ "-" ] version
+    }";
     description = "API Development Environment";
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     license = licenses.postman;
