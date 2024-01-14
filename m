From: "Angel J" <78835633+Iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/24] Update pkgs/data/icons/antu-icon-theme/default.nix
Date: Sun, 14 Jan 2024 06:28:19 +0000
Message-ID: <280874.patch.70cfc77d7b54@nixpkgs.nixlore.dev>
In-Reply-To: <280874@nixpkgs.nixlore.dev>
References: <280874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280874/commits/70cfc77d7b5452b192c76c5b42eec21e4dcaccc2
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: h7x4 <h7x4@nani.wtf>
---
 pkgs/data/icons/antu-icon-theme/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/data/icons/antu-icon-theme/default.nix b/pkgs/data/icons/antu-icon-theme/default.nix
index e420512063dd..25d2b5134a4c 100644
--- a/pkgs/data/icons/antu-icon-theme/default.nix
+++ b/pkgs/data/icons/antu-icon-theme/default.nix
@@ -21,6 +21,7 @@ stdenvNoCC.mkDerivation rec {
   meta = with lib; {
     description = "A smooth icon theme designed for Plasma Desktop";
     homepage = "https://gitlab.com/froodo_alexis/Antu-icons";
+    changelog = "https://gitlab.com/froodo_alexis/Antu-icons/-/releases";
     license = licenses.cc-by-nc-sa-30;
     platforms = platforms.linux;
     maintainers = with maintainers; [ iamanaws ];
