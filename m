From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] chirp: add darwin support
Date: Fri, 21 Feb 2025 15:01:10 +0000
Message-ID: <383966.patch.63d13d07caef@nixpkgs.nixlore.dev>
In-Reply-To: <383966@nixpkgs.nixlore.dev>
References: <383966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383966/commits/63d13d07caef558ed4e09450259b8b7dc0854feb
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has native darwin support, just needed to be enabled.

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ch/chirp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ch/chirp/package.nix b/pkgs/by-name/ch/chirp/package.nix
index ff0312b6d80e..e025ea0e8dd4 100644
--- a/pkgs/by-name/ch/chirp/package.nix
+++ b/pkgs/by-name/ch/chirp/package.nix
@@ -81,6 +81,6 @@ python3Packages.buildPythonApplication {
       wrmilling
       nickcao
     ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
   };
 }
