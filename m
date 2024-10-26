From: "6543" <6543@obermui.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nodeinfo: adopt new package style
Date: Sat, 26 Oct 2024 16:28:53 +0000
Message-ID: <351480.patch.aa96873f08aa@nixpkgs.nixlore.dev>
In-Reply-To: <351480@nixpkgs.nixlore.dev>
References: <351480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351480/commits/aa96873f08aacad32d7aaf1a815097c02646f638
X-GitHub-Login: 6543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/nodeinfo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/no/nodeinfo/package.nix b/pkgs/by-name/no/nodeinfo/package.nix
index 5842433e2ef0..1667a2eb618c 100644
--- a/pkgs/by-name/no/nodeinfo/package.nix
+++ b/pkgs/by-name/no/nodeinfo/package.nix
@@ -22,12 +22,12 @@ buildGoModule rec {
 
   CGO_ENABLED = 0;
 
-  meta = with lib; {
+  meta = {
     mainProgram = "nodeinfo";
     description = "Command line tool to query nodeinfo based on a given domain";
     homepage = "https://codeberg.org/thefederationinfo/nodeinfo-go";
     changelog = "https://codeberg.org/thefederationinfo/nodeinfo-go/releases/tag/v${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ _6543 ];
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers._6543 ];
   };
 }
