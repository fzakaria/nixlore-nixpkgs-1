From: "Fionn Kelleher" <fionn@daytona.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] daytona-bin: add osslate as maintainer
Date: Thu, 18 Apr 2024 17:21:32 +0000
Message-ID: <305098.patch.b0c13e3247bd@nixpkgs.nixlore.dev>
In-Reply-To: <305098@nixpkgs.nixlore.dev>
References: <305098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305098/commits/b0c13e3247bd96a9bbc1bf51cc080ee819038ff7
X-GitHub-Login: oceileachair
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/daytona-bin/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/da/daytona-bin/package.nix b/pkgs/by-name/da/daytona-bin/package.nix
index b55ce06cf425..0c3fa458c7be 100644
--- a/pkgs/by-name/da/daytona-bin/package.nix
+++ b/pkgs/by-name/da/daytona-bin/package.nix
@@ -49,7 +49,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     homepage = "https://github.com/daytonaio/daytona";
     license = lib.licenses.asl20;
     mainProgram = "daytona";
-    maintainers = with lib.maintainers; [ ];
+    maintainers = with lib.maintainers; [ osslate ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
