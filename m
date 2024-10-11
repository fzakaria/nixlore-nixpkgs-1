From: "Felix Uhl" <github@mail.felix-uhl.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] disko: add iFreilicht as a maintainer
Date: Fri, 11 Oct 2024 20:02:56 +0000
Message-ID: <347978.patch.83e573322350@nixpkgs.nixlore.dev>
In-Reply-To: <347978@nixpkgs.nixlore.dev>
References: <347978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347978/commits/83e573322350abba3aa4d5c77eafd6d86272cb90
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/disko/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/di/disko/package.nix b/pkgs/by-name/di/disko/package.nix
index 0883a9bc46b0..2a3818f45eb3 100644
--- a/pkgs/by-name/di/disko/package.nix
+++ b/pkgs/by-name/di/disko/package.nix
@@ -49,7 +49,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     description = "Declarative disk partitioning and formatting using nix";
     license = lib.licenses.mit;
     mainProgram = "disko";
-    maintainers = with lib.maintainers; [ mic92 lassulus ];
+    maintainers = with lib.maintainers; [ mic92 lassulus iFreilicht ];
     platforms = lib.platforms.linux;
   };
 })
