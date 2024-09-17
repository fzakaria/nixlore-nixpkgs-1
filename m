From: "Nate Smith" <nate@theinternate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tigerbeetle: build on darwin
Date: Tue, 17 Sep 2024 15:10:38 +0000
Message-ID: <342564.patch.1ad0c2106f17@nixpkgs.nixlore.dev>
In-Reply-To: <342564@nixpkgs.nixlore.dev>
References: <342564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342564/commits/1ad0c2106f17672a912f3e0c57625e67f990c26c
X-GitHub-Login: nwjsmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tigerbeetle/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/ti/tigerbeetle/package.nix b/pkgs/by-name/ti/tigerbeetle/package.nix
index 74ae6399b33b..85f147e4e5b0 100644
--- a/pkgs/by-name/ti/tigerbeetle/package.nix
+++ b/pkgs/by-name/ti/tigerbeetle/package.nix
@@ -46,8 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://tigerbeetle.com/";
     description = "Financial accounting database designed to be distributed and fast";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ danielsidhion ];
-    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ danielsidhion nwjsmith ];
     mainProgram = "tigerbeetle";
   };
 })
