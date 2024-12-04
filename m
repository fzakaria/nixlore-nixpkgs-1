From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] tdf: formatting
Date: Wed, 04 Dec 2024 18:21:26 +0000
Message-ID: <361832.patch.dfea47c40191@nixpkgs.nixlore.dev>
In-Reply-To: <361832@nixpkgs.nixlore.dev>
References: <361832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361832/commits/dfea47c4019100368972779f9e376043346b9e9e
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/td/tdf/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/td/tdf/package.nix b/pkgs/by-name/td/tdf/package.nix
index 3d9edfff3033..98c6f16a1c05 100644
--- a/pkgs/by-name/td/tdf/package.nix
+++ b/pkgs/by-name/td/tdf/package.nix
@@ -48,7 +48,10 @@ rustPlatform.buildRustPackage {
     description = "Tui-based PDF viewer";
     homepage = "https://github.com/itsjunetime/tdf";
     license = lib.licenses.mpl20;
-    maintainers = with lib.maintainers; [ luftmensch-luftmensch DieracDelta ];
+    maintainers = with lib.maintainers; [
+      luftmensch-luftmensch
+      DieracDelta
+    ];
     mainProgram = "tdf";
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
