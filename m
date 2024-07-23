From: "Berry Phillips" <berryphillips@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] civo: remove berryp from maintainers
Date: Tue, 23 Jul 2024 02:15:36 +0000
Message-ID: <329308.patch.cd6e4a6457e8@nixpkgs.nixlore.dev>
In-Reply-To: <329308@nixpkgs.nixlore.dev>
References: <329308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329308/commits/cd6e4a6457e8989e07a7ffa97138f101ac3a01d3
X-GitHub-Login: berryp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/civo/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/civo/default.nix b/pkgs/applications/networking/cluster/civo/default.nix
index 1e2e220437fe..0c676bed1c0b 100644
--- a/pkgs/applications/networking/cluster/civo/default.nix
+++ b/pkgs/applications/networking/cluster/civo/default.nix
@@ -42,6 +42,6 @@ buildGoModule rec {
     mainProgram = "civo";
     homepage = "https://github.com/civo/cli";
     license = licenses.asl20;
-    maintainers = with maintainers; [ berryp ];
+    maintainers = with maintainers; [ ];
   };
 }
