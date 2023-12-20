From: "Bruno Rodrigues" <brodriguesco@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] Update default.nix
Date: Wed, 20 Dec 2023 13:54:47 +0000
Message-ID: <275649.patch.1f1623bc18b9@nixpkgs.nixlore.dev>
In-Reply-To: <275649@nixpkgs.nixlore.dev>
References: <275649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275649/commits/1f1623bc18b9f946c0dcb7e0bd0d529c6909ccb5
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/rstudio/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/rstudio/default.nix b/pkgs/applications/editors/rstudio/default.nix
index e7c9b3f435bb..ab8c8cb14777 100644
--- a/pkgs/applications/editors/rstudio/default.nix
+++ b/pkgs/applications/editors/rstudio/default.nix
@@ -51,7 +51,7 @@ let
     owner = "rstudio";
     repo = "rstudio";
     rev = "v${version}";
-    hash = "";
+    hash = "sha256-dJBnUsGUshzPwl9Ns8lTdIiQGjeLExAywUuTpBNSKEM=";
   };
 
   mathJaxSrc = fetchurl {
