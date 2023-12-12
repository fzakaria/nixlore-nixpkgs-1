From: "pacien" <pacien.trangirard@pacien.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] zrepl: set meta.mainProgram
Date: Tue, 12 Dec 2023 01:49:16 +0000
Message-ID: <273691.patch.a7d4967ded3a@nixpkgs.nixlore.dev>
In-Reply-To: <273691@nixpkgs.nixlore.dev>
References: <273691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273691/commits/a7d4967ded3a89ce640ef1491d24fca85b66e0d4
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 960547b46f34c1c1bbf972de0c3b80847c2c5b0b)
---
 pkgs/tools/backup/zrepl/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/backup/zrepl/default.nix b/pkgs/tools/backup/zrepl/default.nix
index 0a45c8c2aef1..b0e0f75fe8c6 100644
--- a/pkgs/tools/backup/zrepl/default.nix
+++ b/pkgs/tools/backup/zrepl/default.nix
@@ -45,5 +45,6 @@ buildGoModule rec {
     platforms = platforms.linux;
     license = licenses.mit;
     maintainers = with maintainers; [ cole-h danderson mdlayher ];
+    mainProgram = "zrepl";
   };
 }
