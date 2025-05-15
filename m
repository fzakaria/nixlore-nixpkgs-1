From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] spiped: remove tomfitzhenry as maintainer
Date: Thu, 15 May 2025 13:31:40 +0000
Message-ID: <407356.patch.8c469ad5922b@nixpkgs.nixlore.dev>
In-Reply-To: <407356@nixpkgs.nixlore.dev>
References: <407356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407356/commits/8c469ad5922b09a63d80f3c876c89ad8fbd3f137
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/spiped.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/spiped.nix b/nixos/tests/spiped.nix
index a39fc2fd722b..994ec2be02e4 100644
--- a/nixos/tests/spiped.nix
+++ b/nixos/tests/spiped.nix
@@ -5,7 +5,7 @@ in
 {
   name = "spiped";
   meta = with pkgs.lib.maintainers; {
-    maintainers = [ tomfitzhenry ];
+    maintainers = [ ];
   };
 
   nodes = {
