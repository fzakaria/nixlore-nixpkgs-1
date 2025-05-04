From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zenergy: mark for x86_64-linux only
Date: Sun, 04 May 2025 06:12:30 +0000
Message-ID: <404054.patch.67cd06f94d2c@nixpkgs.nixlore.dev>
In-Reply-To: <404054@nixpkgs.nixlore.dev>
References: <404054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404054/commits/67cd06f94d2ccf6e3c530031858ce37a2797f90d
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ihar Hrachyshka <ihar.hrachyshka@gmail.com>
---
 pkgs/os-specific/linux/zenergy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/zenergy/default.nix b/pkgs/os-specific/linux/zenergy/default.nix
index d78c02e0dd2d..e15a3a2f045d 100644
--- a/pkgs/os-specific/linux/zenergy/default.nix
+++ b/pkgs/os-specific/linux/zenergy/default.nix
@@ -41,6 +41,6 @@ stdenv.mkDerivation {
     homepage = "https://github.com/BoukeHaarsma23/zenergy";
     license = licenses.gpl2Only;
     maintainers = with maintainers; [ wizardlink ];
-    platforms = platforms.linux;
+    platforms = [ "x86_64-linux" ];
   };
 }
