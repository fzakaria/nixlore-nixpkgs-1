From: "Enrico Renna" <115326412+e-renna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] fix: change description
Date: Mon, 22 Jul 2024 17:54:58 +0000
Message-ID: <329209.patch.9da69f907e36@nixpkgs.nixlore.dev>
In-Reply-To: <329209@nixpkgs.nixlore.dev>
References: <329209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329209/commits/9da69f907e367844973447ec68edff164d7fcd7f
X-GitHub-Login: 4nner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
---
 pkgs/by-name/ow/owncloud-client-nautilus/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ow/owncloud-client-nautilus/package.nix b/pkgs/by-name/ow/owncloud-client-nautilus/package.nix
index bf71d5af3ad5..10a2535fed85 100644
--- a/pkgs/by-name/ow/owncloud-client-nautilus/package.nix
+++ b/pkgs/by-name/ow/owncloud-client-nautilus/package.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
   '';
 
   meta = with lib; {
-    description = "ownCloud client extension for Nautilus.";
+    description = "ownCloud client extension for Nautilus";
     license = licenses.gpl2;
     maintainers = with maintainers; [ e-renna ];
     homepage = "https://github.com/owncloud/client-desktop-shell-integration-nautilus";
