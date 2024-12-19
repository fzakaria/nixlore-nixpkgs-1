From: "Nabeen Tiwaree" <nabeen0x01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] Update pkgs/by-name/rw/rwalk/package.nix
Date: Thu, 19 Dec 2024 16:15:28 +0000
Message-ID: <366586.patch.6773cf931453@nixpkgs.nixlore.dev>
In-Reply-To: <366586@nixpkgs.nixlore.dev>
References: <366586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366586/commits/6773cf93145373a606e95e6daee982a9c3bcf1f9
X-GitHub-Login: pwnwriter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Gaétan Lepage <33058747+GaetanLepage@users.noreply.github.com>
---
 pkgs/by-name/rw/rwalk/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/rw/rwalk/package.nix b/pkgs/by-name/rw/rwalk/package.nix
index 541b8da37d70..fdfee841305f 100644
--- a/pkgs/by-name/rw/rwalk/package.nix
+++ b/pkgs/by-name/rw/rwalk/package.nix
@@ -35,7 +35,7 @@ rustPlatform.buildRustPackage rec {
   };
 
   meta = {
-    description = "A blazingly fast web directory scanner written in Rust";
+    description = "Blazingly fast web directory scanner written in Rust";
     homepage = "https://github.com/cestef/rwalk";
     changelog = "https://github.com/cestef/rwalk/blob/v${version}/CHANGELOG.md";
     license = lib.licenses.mit;
