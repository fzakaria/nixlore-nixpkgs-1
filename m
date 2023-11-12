From: "Chen" <i@cuichen.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] abella: add chen as maintainer
Date: Sun, 12 Nov 2023 01:46:58 +0000
Message-ID: <266947.patch.974e495f5738@nixpkgs.nixlore.dev>
In-Reply-To: <266947@nixpkgs.nixlore.dev>
References: <266947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266947/commits/974e495f5738f302ecf6037396c3872822f650d2
X-GitHub-Login: cu1ch3n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/logic/abella/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/logic/abella/default.nix b/pkgs/applications/science/logic/abella/default.nix
index 1d0c72359cfc..6cb6112d02c2 100644
--- a/pkgs/applications/science/logic/abella/default.nix
+++ b/pkgs/applications/science/logic/abella/default.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
     '';
     homepage = "http://abella-prover.org/";
     license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ bcdarwin ciil ];
+    maintainers = with lib.maintainers; [ bcdarwin ciil chen ];
     platforms = lib.platforms.unix;
   };
 }
