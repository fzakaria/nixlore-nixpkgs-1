From: "Angel J" <78835633+Iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/24] Update pkgs/data/icons/kuyen-icon-theme/default.nix
Date: Sun, 14 Jan 2024 06:28:18 +0000
Message-ID: <280874.patch.c97b5dfbe0ab@nixpkgs.nixlore.dev>
In-Reply-To: <280874@nixpkgs.nixlore.dev>
References: <280874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280874/commits/c97b5dfbe0abb9807ac96e6b7a757cf9636f5317
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: h7x4 <h7x4@nani.wtf>
---
 pkgs/data/icons/kuyen-icon-theme/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/data/icons/kuyen-icon-theme/default.nix b/pkgs/data/icons/kuyen-icon-theme/default.nix
index 6ceb44b4027c..20c19b849258 100644
--- a/pkgs/data/icons/kuyen-icon-theme/default.nix
+++ b/pkgs/data/icons/kuyen-icon-theme/default.nix
@@ -21,6 +21,7 @@ stdenvNoCC.mkDerivation rec {
   meta = with lib; {
     description = "A colourful flat theme designed for Plasma Desktop";
     homepage = "https://gitlab.com/froodo_alexis/kuyen-icons";
+    changelog = "https://gitlab.com/froodo_alexis/kuyen-icons/-/releases";
     license = licenses.cc-by-nc-sa-30;
     platforms = platforms.linux;
     maintainers = with maintainers; [ iamanaws ];
