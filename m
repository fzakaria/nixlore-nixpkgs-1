From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] photofield: add meta.mainProgram
Date: Thu, 23 Nov 2023 12:14:02 +0000
Message-ID: <269433.patch.7e9c976322b8@nixpkgs.nixlore.dev>
In-Reply-To: <269433@nixpkgs.nixlore.dev>
References: <269433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269433/commits/7e9c976322b8e8045c739b8d1c34b978cee843bb
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/photofield/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/photofield/default.nix b/pkgs/servers/photofield/default.nix
index da28c695db16..ffb647c03be5 100644
--- a/pkgs/servers/photofield/default.nix
+++ b/pkgs/servers/photofield/default.nix
@@ -72,6 +72,7 @@ buildGoModule rec {
     description = "Experimental fast photo viewer";
     homepage = "https://github.com/SmilyOrg/photofield";
     license = licenses.mit;
+    mainProgram = "photofield";
     maintainers = with maintainers; [ dit7ya ];
   };
 }
