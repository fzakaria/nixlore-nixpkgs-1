From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] vigra: add ShamrockLee as a maintainer
Date: Sun, 26 Jan 2025 23:16:15 +0000
Message-ID: <377159.patch.7e2c191ddb4b@nixpkgs.nixlore.dev>
In-Reply-To: <377159@nixpkgs.nixlore.dev>
References: <377159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377159/commits/7e2c191ddb4bf7f147e1ea5f0c5d96b104de01af
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fd78733bc5ee3371f4f239f2b232b48b62ae5f01)
---
 pkgs/development/libraries/vigra/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/vigra/default.nix b/pkgs/development/libraries/vigra/default.nix
index b3b4ef750890..18cb383651cf 100644
--- a/pkgs/development/libraries/vigra/default.nix
+++ b/pkgs/development/libraries/vigra/default.nix
@@ -71,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "vigra-config";
     homepage = "https://hci.iwr.uni-heidelberg.de/vigra";
     license = licenses.mit;
-    maintainers = [ ];
+    maintainers = with maintainers; [ ShamrockLee ];
     platforms = platforms.unix;
   };
 })
