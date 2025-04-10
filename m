From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/30] nixos/tests/cosmic: update maintainers to COSMIC team
Date: Thu, 10 Apr 2025 19:40:37 +0000
Message-ID: <397791.patch.38ec1a000704@nixpkgs.nixlore.dev>
In-Reply-To: <397791@nixpkgs.nixlore.dev>
References: <397791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397791/commits/38ec1a000704391946b8242f50276cecff098df4
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/cosmic.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/nixos/tests/cosmic.nix b/nixos/tests/cosmic.nix
index 44df8fb1da49..227640c078ee 100644
--- a/nixos/tests/cosmic.nix
+++ b/nixos/tests/cosmic.nix
@@ -12,9 +12,7 @@
 
   meta = {
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [
-      thefossguy
-    ];
+    maintainers = lib.teams.cosmic.members;
   };
 
   nodes.machine = {
