From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] z3: add numinit as maintainer
Date: Sat, 18 Jan 2025 19:44:55 +0000
Message-ID: <374875.patch.d7b0057b733a@nixpkgs.nixlore.dev>
In-Reply-To: <374875@nixpkgs.nixlore.dev>
References: <374875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374875/commits/d7b0057b733a73060cdca4970182c574f671fcb2
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also maintain KLEE and STP, and use z3.

(cherry picked from commit 5a15eeca82b9c33772380699b4d4e50203783bde)
---
 pkgs/applications/science/logic/z3/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/logic/z3/default.nix b/pkgs/applications/science/logic/z3/default.nix
index e885ecfdb78e..2eacb2c4ef0b 100644
--- a/pkgs/applications/science/logic/z3/default.nix
+++ b/pkgs/applications/science/logic/z3/default.nix
@@ -89,7 +89,7 @@ let common = { version, sha256, patches ? [ ], tag ? "z3" }:
       changelog = "https://github.com/Z3Prover/z3/releases/tag/z3-${version}";
       license = licenses.mit;
       platforms = platforms.unix;
-      maintainers = with maintainers; [ thoughtpolice ttuegel ];
+      maintainers = with maintainers; [ thoughtpolice ttuegel numinit ];
     };
   };
 in
