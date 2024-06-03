From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] maven: remove cko from maintainers
Date: Mon, 03 Jun 2024 00:08:35 +0000
Message-ID: <316769.patch.ee67572e2b7f@nixpkgs.nixlore.dev>
In-Reply-To: <316769@nixpkgs.nixlore.dev>
References: <316769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316769/commits/ee67572e2b7f8372b25a688bbac572cb5d67e77d
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since theey is not active anymore.

Warning: orphaned package.
---
 pkgs/development/tools/build-managers/apache-maven/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/apache-maven/default.nix b/pkgs/development/tools/build-managers/apache-maven/default.nix
index c8b5fdaa04a9..8470c333ac6f 100644
--- a/pkgs/development/tools/build-managers/apache-maven/default.nix
+++ b/pkgs/development/tools/build-managers/apache-maven/default.nix
@@ -45,6 +45,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     homepage = "https://maven.apache.org/";
     license = licenses.asl20;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ cko ];
+    maintainers = with maintainers; [ ];
   };
 })
