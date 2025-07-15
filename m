From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] oxidized: add liberodark to maintainers
Date: Tue, 15 Jul 2025 10:40:52 +0000
Message-ID: <425381.patch.5e6b052fc149@nixpkgs.nixlore.dev>
In-Reply-To: <425381@nixpkgs.nixlore.dev>
References: <425381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425381/commits/5e6b052fc149d3c0e99aa68adf82a50b43eb6229
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ox/oxidized/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ox/oxidized/package.nix b/pkgs/by-name/ox/oxidized/package.nix
index eb86fece73cc..046add730c65 100644
--- a/pkgs/by-name/ox/oxidized/package.nix
+++ b/pkgs/by-name/ox/oxidized/package.nix
@@ -74,7 +74,10 @@ bundlerApp {
     description = "Network device configuration backup tool. It's a RANCID replacement";
     homepage = "https://github.com/ytti/oxidized";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ nicknovitski ];
+    maintainers = with lib.maintainers; [
+      nicknovitski
+      liberodark
+    ];
     teams = with lib.teams; [ wdz ];
     platforms = lib.platforms.linux;
   };
