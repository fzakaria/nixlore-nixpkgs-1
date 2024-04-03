From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] valeStyles: add katexochen to maintainers
Date: Wed, 03 Apr 2024 10:23:45 +0000
Message-ID: <301204.patch.c354f95643da@nixpkgs.nixlore.dev>
In-Reply-To: <301204@nixpkgs.nixlore.dev>
References: <301204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301204/commits/c354f95643da99c1e08cb4a89bbc44f43c309402
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/vale/styles.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/text/vale/styles.nix b/pkgs/tools/text/vale/styles.nix
index 16191fbb7502..f2513289a548 100644
--- a/pkgs/tools/text/vale/styles.nix
+++ b/pkgs/tools/text/vale/styles.nix
@@ -25,6 +25,7 @@ let
 
       meta = {
         platforms = lib.platforms.all;
+        maintainers = with lib.maintainers; [ katexochen ];
       } // (args.meta or { });
     } // removeAttrs args [ "meta" "name" ]);
 in
