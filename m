From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] steampipe: add anthonyroussel to maintainers
Date: Tue, 26 Mar 2024 11:29:16 +0000
Message-ID: <299160.patch.9cb5bf51e61b@nixpkgs.nixlore.dev>
In-Reply-To: <299160@nixpkgs.nixlore.dev>
References: <299160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299160/commits/9cb5bf51e61b97b953ad515f7264e778282362c2
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/steampipe/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/steampipe/package.nix b/pkgs/by-name/st/steampipe/package.nix
index 017c37d95c44..c84a7383b227 100644
--- a/pkgs/by-name/st/steampipe/package.nix
+++ b/pkgs/by-name/st/steampipe/package.nix
@@ -70,7 +70,7 @@ buildGoModule rec {
     description = "select * from cloud;";
     license = licenses.agpl3Only;
     mainProgram = "steampipe";
-    maintainers = with maintainers; [ hardselius ];
+    maintainers = with maintainers; [ hardselius anthonyroussel ];
     changelog = "https://github.com/turbot/steampipe/blob/v${version}/CHANGELOG.md";
   };
 }
