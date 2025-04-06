From: "Javier Olaechea" <pirata@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linuxPackages.digimend: Add PuercoPop as a maintainer
Date: Sun, 06 Apr 2025 06:20:44 +0000
Message-ID: <396494.patch.f3354197c4a4@nixpkgs.nixlore.dev>
In-Reply-To: <396494@nixpkgs.nixlore.dev>
References: <396494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396494/commits/f3354197c4a4db85594280875b28d2a688ae7534
X-GitHub-Login: PuercoPop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/digimend/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/digimend/default.nix b/pkgs/os-specific/linux/digimend/default.nix
index a81dc28b948b..926e024d9e3e 100644
--- a/pkgs/os-specific/linux/digimend/default.nix
+++ b/pkgs/os-specific/linux/digimend/default.nix
@@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
     description = "DIGImend graphics tablet drivers for the Linux kernel";
     homepage = "https://digimend.github.io/";
     license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ ];
+    maintainers = with maintainers; [ PuercoPop ];
     platforms = platforms.linux;
   };
 }
