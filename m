From: "Christian Friedow" <christian@friedow.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] centerpiece: add friedow as a maintainer
Date: Tue, 11 Jun 2024 18:40:37 +0000
Message-ID: <319115.patch.8b951b9cb19a@nixpkgs.nixlore.dev>
In-Reply-To: <319115@nixpkgs.nixlore.dev>
References: <319115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319115/commits/8b951b9cb19a6d589a0c1ac178e50d0874d911d1
X-GitHub-Login: friedow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/centerpiece/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ce/centerpiece/package.nix b/pkgs/by-name/ce/centerpiece/package.nix
index cd4bfcf1b2a5..f6d3f1a9a2f2 100644
--- a/pkgs/by-name/ce/centerpiece/package.nix
+++ b/pkgs/by-name/ce/centerpiece/package.nix
@@ -48,7 +48,7 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/friedow/centerpiece";
     description = "Your trusty omnibox search";
     license = licenses.mit;
-    maintainers = with maintainers; [ a-kenji ];
+    maintainers = with maintainers; [ a-kenji friedow ];
     platforms = platforms.linux;
     mainProgram = "centerpiece";
   };
