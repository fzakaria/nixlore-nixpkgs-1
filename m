From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update nixos/modules/services/misc/paperless.nix
Date: Mon, 13 Jan 2025 14:45:39 +0000
Message-ID: <373472.patch.0e46bf122240@nixpkgs.nixlore.dev>
In-Reply-To: <373472@nixpkgs.nixlore.dev>
References: <373472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373472/commits/0e46bf122240c76f70f826fb6a9fb8aadf6e38d1
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: erikarvstedt <36110478+erikarvstedt@users.noreply.github.com>
---
 nixos/modules/services/misc/paperless.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
index 5410c76eee12..1f176cdaa408 100644
--- a/nixos/modules/services/misc/paperless.nix
+++ b/nixos/modules/services/misc/paperless.nix
@@ -259,7 +259,7 @@ in
       directory = lib.mkOption {
         type = lib.types.str;
         default = cfg.dataDir + "/export";
-        defaultText = lib.literalExpression "$''{config.services.paperless.dataDir}/export";
+        defaultText = lib.literalExpression "\${config.services.paperless.dataDir}/export";
         description = "Directory to store export.";
       };
 
