From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nixos/tomcat: add anthonyroussel to maintainers
Date: Tue, 05 Dec 2023 18:34:19 +0000
Message-ID: <272317.patch.8dc3d99088d6@nixpkgs.nixlore.dev>
In-Reply-To: <272317@nixpkgs.nixlore.dev>
References: <272317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272317/commits/8dc3d99088d6a6cb3ed72b836dcdcf960d39a2d8
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9a5f5ee7d3bae6c42b95c5b0f5d2a1bb5243a5d5)
---
 nixos/modules/services/web-servers/tomcat.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/tomcat.nix b/nixos/modules/services/web-servers/tomcat.nix
index 30d6b99fcfda..8430265eabce 100644
--- a/nixos/modules/services/web-servers/tomcat.nix
+++ b/nixos/modules/services/web-servers/tomcat.nix
@@ -8,7 +8,7 @@ in
 
 {
   meta = {
-    maintainers = with lib.maintainers; [ danbst ];
+    maintainers = with lib.maintainers; [ danbst anthonyroussel ];
   };
 
   ###### interface
