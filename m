From: "Mutsuha Asada" <me@momee.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] satysfi: added @momeemt to maintainer
Date: Thu, 09 Jan 2025 08:44:21 +0000
Message-ID: <372315.patch.4e5f21d4eaad@nixpkgs.nixlore.dev>
In-Reply-To: <372315@nixpkgs.nixlore.dev>
References: <372315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372315/commits/4e5f21d4eaadc824878563ff9d87d4a05974d8bf
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/satysfi/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sa/satysfi/package.nix b/pkgs/by-name/sa/satysfi/package.nix
index 4b3afcf4a3a5..4b0c4ddab839 100644
--- a/pkgs/by-name/sa/satysfi/package.nix
+++ b/pkgs/by-name/sa/satysfi/package.nix
@@ -90,7 +90,10 @@ ocamlPackages.buildDunePackage {
     description = "Statically-typed, functional typesetting system";
     changelog = "https://github.com/gfngfn/SATySFi/blob/v${version}/CHANGELOG.md";
     license = lib.licenses.lgpl3Only;
-    maintainers = with lib.maintainers; [ mt-caret ];
+    maintainers = with lib.maintainers; [
+      mt-caret
+      momeemt
+    ];
     platforms = lib.platforms.all;
     mainProgram = "satysfi";
   };
