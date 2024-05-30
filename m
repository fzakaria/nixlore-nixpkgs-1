From: "oluceps" <i@oluceps.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/by-name/si/simp/package.nix
Date: Thu, 30 May 2024 07:43:49 +0000
Message-ID: <315825.patch.a77618b36206@nixpkgs.nixlore.dev>
In-Reply-To: <315825@nixpkgs.nixlore.dev>
References: <315825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315825/commits/a77618b36206561d5030e7299c89562875f397d5
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
---
 pkgs/by-name/si/simp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/si/simp/package.nix b/pkgs/by-name/si/simp/package.nix
index 575f5f380fc1..caebdfd51f48 100644
--- a/pkgs/by-name/si/simp/package.nix
+++ b/pkgs/by-name/si/simp/package.nix
@@ -73,7 +73,7 @@ rustPlatform.buildRustPackage rec {
   ];
   postInstall = ''
     mkdir -p $out/share/icons/hicolor/256x256/apps
-    cp $src/icon.png $out/share/icons/hicolor/256x256/apps/
+    install -Dm644 -t $out/share/icons/hicolor/256x256/apps/ $src/icon.png
   '';
 
   meta = {
