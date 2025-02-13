From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] oboete: add HeitorAugustoLN as a maintainer
Date: Thu, 13 Feb 2025 18:35:44 +0000
Message-ID: <381829.patch.50e7d579aa6c@nixpkgs.nixlore.dev>
In-Reply-To: <381829@nixpkgs.nixlore.dev>
References: <381829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381829/commits/50e7d579aa6caffeca66b86e57ef368a710e5090
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ob/oboete/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ob/oboete/package.nix b/pkgs/by-name/ob/oboete/package.nix
index 779ff37241e1..5c8f86b09648 100644
--- a/pkgs/by-name/ob/oboete/package.nix
+++ b/pkgs/by-name/ob/oboete/package.nix
@@ -34,7 +34,10 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/mariinkys/oboete";
     changelog = "https://github.com/mariinkys/oboete/releases/tag/${version}";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ GaetanLepage ];
+    maintainers = with lib.maintainers; [
+      GaetanLepage
+      HeitorAugustoLN
+    ];
     platforms = lib.platforms.linux;
     mainProgram = "oboete";
   };
