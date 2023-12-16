From: "David Yamnitsky" <david@yamnitsky.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mold: remove myself as a maintainer
Date: Sat, 16 Dec 2023 18:41:34 +0000
Message-ID: <274782.patch.0566f3f1a1a1@nixpkgs.nixlore.dev>
In-Reply-To: <274782@nixpkgs.nixlore.dev>
References: <274782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274782/commits/0566f3f1a1a14d2a32d0ac4274034375fbd33866
X-GitHub-Login: nitsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/mold/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/mold/default.nix b/pkgs/development/tools/mold/default.nix
index a5ac2dd3380c..9f9599e047dc 100644
--- a/pkgs/development/tools/mold/default.nix
+++ b/pkgs/development/tools/mold/default.nix
@@ -114,6 +114,6 @@ stdenv.mkDerivation rec {
     license = licenses.mit;
     platforms = platforms.unix;
     mainProgram = "mold";
-    maintainers = with maintainers; [ azahi nitsky paveloom ];
+    maintainers = with maintainers; [ azahi paveloom ];
   };
 }
