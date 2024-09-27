From: "liyangau" <li.yang@konghq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] deck: add meta.mainProgram
Date: Fri, 27 Sep 2024 00:43:36 +0000
Message-ID: <344763.patch.96b21f730b24@nixpkgs.nixlore.dev>
In-Reply-To: <344763@nixpkgs.nixlore.dev>
References: <344763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344763/commits/96b21f730b24438123f2d94e2a2d9f995a5791fc
X-GitHub-Login: liyangau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deck/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/de/deck/package.nix b/pkgs/by-name/de/deck/package.nix
index 2e6862165274..c1cdcf6f7070 100644
--- a/pkgs/by-name/de/deck/package.nix
+++ b/pkgs/by-name/de/deck/package.nix
@@ -34,6 +34,7 @@ buildGoModule rec {
     description = "Configuration management and drift detection tool for Kong";
     homepage = "https://github.com/Kong/deck";
     license = licenses.asl20;
+    mainProgram = "deck";
     maintainers = with maintainers; [ liyangau ];
   };
 }
