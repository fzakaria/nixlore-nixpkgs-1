From: "Angel J" <78835633+Iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/24] Update pkgs/data/icons/antu-icon-theme/default.nix
Date: Sun, 14 Jan 2024 06:28:24 +0000
Message-ID: <280874.patch.cf1cbf37f291@nixpkgs.nixlore.dev>
In-Reply-To: <280874@nixpkgs.nixlore.dev>
References: <280874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280874/commits/cf1cbf37f291be000b5dc95410d4be6b25dc02b2
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: h7x4 <h7x4@nani.wtf>
---
 pkgs/data/icons/antu-icon-theme/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/data/icons/antu-icon-theme/default.nix b/pkgs/data/icons/antu-icon-theme/default.nix
index f8110228dfd7..7f55b9c4e442 100644
--- a/pkgs/data/icons/antu-icon-theme/default.nix
+++ b/pkgs/data/icons/antu-icon-theme/default.nix
@@ -1,6 +1,6 @@
 { lib, stdenvNoCC, fetchFromGitLab }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation {
   pname = "antu-icon-theme";
   version = "0-unstable-2024-01-23";
 
