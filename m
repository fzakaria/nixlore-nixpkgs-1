From: "Locochoco" <ivanrwpf@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] owmods-cli: add bwc9876 and spoonbaker as maintainers
Date: Sat, 09 Mar 2024 03:10:22 +0000
Message-ID: <294409.patch.6e11881ea164@nixpkgs.nixlore.dev>
In-Reply-To: <294409@nixpkgs.nixlore.dev>
References: <294409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294409/commits/6e11881ea164ffa3e2a70ecc346f277b3d6540cd
X-GitHub-Login: loco-choco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ow/owmods-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ow/owmods-cli/package.nix b/pkgs/by-name/ow/owmods-cli/package.nix
index 18192a5714ff..c5296570abe6 100644
--- a/pkgs/by-name/ow/owmods-cli/package.nix
+++ b/pkgs/by-name/ow/owmods-cli/package.nix
@@ -65,6 +65,6 @@ rustPlatform.buildRustPackage rec {
     changelog = "https://github.com/ow-mods/ow-mod-man/releases/tag/cli_v${version}";
     mainProgram = "owmods";
     license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ locochoco ];
+    maintainers = with maintainers; [ bwc9876 spoonbaker locochoco ];
   };
 }
