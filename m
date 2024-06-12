From: "Chris McDonough" <chrism@plope.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] Update pkgs/by-name/rd/rdio-scanner/package.nix
Date: Wed, 12 Jun 2024 06:56:36 +0000
Message-ID: <319249.patch.25c5954a2f08@nixpkgs.nixlore.dev>
In-Reply-To: <319249@nixpkgs.nixlore.dev>
References: <319249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319249/commits/25c5954a2f087acbc6ddbdb35138122b4b6eb031
X-GitHub-Login: mcdonc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

;)

Co-authored-by: Leah Amelia Chen <github@acc.pluie.me>
---
 pkgs/by-name/rd/rdio-scanner/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/rd/rdio-scanner/package.nix b/pkgs/by-name/rd/rdio-scanner/package.nix
index 92240c4f7a92..ab87a7831004 100644
--- a/pkgs/by-name/rd/rdio-scanner/package.nix
+++ b/pkgs/by-name/rd/rdio-scanner/package.nix
@@ -44,4 +44,4 @@ buildGoModule {
     platforms = lib.platforms.linux;
     mainProgram = "rdio-scanner";
   };
-};
+}
