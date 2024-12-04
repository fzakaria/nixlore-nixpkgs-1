From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] tdf: add DieracDelta as maintainer
Date: Wed, 04 Dec 2024 18:21:24 +0000
Message-ID: <361832.patch.08d9186163ff@nixpkgs.nixlore.dev>
In-Reply-To: <361832@nixpkgs.nixlore.dev>
References: <361832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361832/commits/08d9186163ff564e4520f25edda8ceb0d4610ac5
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/td/tdf/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/td/tdf/package.nix b/pkgs/by-name/td/tdf/package.nix
index 040e6a26f375..9a5e36c7d142 100644
--- a/pkgs/by-name/td/tdf/package.nix
+++ b/pkgs/by-name/td/tdf/package.nix
@@ -48,7 +48,7 @@ rustPlatform.buildRustPackage {
     description = "Tui-based PDF viewer";
     homepage = "https://github.com/itsjunetime/tdf";
     license = lib.licenses.mpl20;
-    maintainers = with lib.maintainers; [ luftmensch-luftmensch ];
+    maintainers = with lib.maintainers; [ luftmensch-luftmensch DieracDelta ];
     mainProgram = "tdf";
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
