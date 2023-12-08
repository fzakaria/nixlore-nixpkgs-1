From: "ewuuwe" <oswald.xaver@outlook.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] Remove unnecessary pkgs argument
Date: Fri, 08 Dec 2023 21:34:26 +0000
Message-ID: <272993.patch.99817acca6f9@nixpkgs.nixlore.dev>
In-Reply-To: <272993@nixpkgs.nixlore.dev>
References: <272993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272993/commits/99817acca6f96f6d4b3e0ca75e91544234a32142
X-GitHub-Login: EwuUwe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/gnome-resources/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/tools/system/gnome-resources/default.nix b/pkgs/tools/system/gnome-resources/default.nix
index f21af2da47d1..4a6bdbcf95de 100644
--- a/pkgs/tools/system/gnome-resources/default.nix
+++ b/pkgs/tools/system/gnome-resources/default.nix
@@ -1,5 +1,4 @@
-{ pkgs
-, fetchFromGitHub
+{ fetchFromGitHub
 , stdenv
 , lib
 , appstream-glib
