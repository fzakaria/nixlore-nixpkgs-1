From: "illfygli" <owl@u8.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] remove myself from oils-for-unix package
Date: Tue, 25 Jun 2024 10:35:57 +0000
Message-ID: <322371.patch.6628836070d4@nixpkgs.nixlore.dev>
In-Reply-To: <322371@nixpkgs.nixlore.dev>
References: <322371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322371/commits/6628836070d426886083ad108e26bd31c5919fbe
X-GitHub-Login: illfygli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oi/oils-for-unix/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/oi/oils-for-unix/package.nix b/pkgs/by-name/oi/oils-for-unix/package.nix
index 9ef34ac0d0ba..67dbc80e8afc 100644
--- a/pkgs/by-name/oi/oils-for-unix/package.nix
+++ b/pkgs/by-name/oi/oils-for-unix/package.nix
@@ -59,7 +59,7 @@ stdenv.mkDerivation rec {
     license = lib.licenses.asl20;
 
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ alva mkg20001 melkor333 ];
+    maintainers = with lib.maintainers; [ mkg20001 melkor333 ];
     changelog = "https://www.oilshell.org/release/${version}/changelog.html";
   };
 
