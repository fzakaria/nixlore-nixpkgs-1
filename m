From: "Angel J" <78835633+Iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/24] Update pkgs/data/icons/kuyen-icon-theme/default.nix
Date: Sun, 14 Jan 2024 06:28:25 +0000
Message-ID: <280874.patch.d4cc761a24ee@nixpkgs.nixlore.dev>
In-Reply-To: <280874@nixpkgs.nixlore.dev>
References: <280874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280874/commits/d4cc761a24eed1c621d396371206cf529d0af634
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: h7x4 <h7x4@nani.wtf>
---
 pkgs/data/icons/kuyen-icon-theme/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/data/icons/kuyen-icon-theme/default.nix b/pkgs/data/icons/kuyen-icon-theme/default.nix
index ed10c360b2e1..09afc41c3cb6 100644
--- a/pkgs/data/icons/kuyen-icon-theme/default.nix
+++ b/pkgs/data/icons/kuyen-icon-theme/default.nix
@@ -1,6 +1,6 @@
 { lib, stdenvNoCC, fetchFromGitLab }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation {
   pname = "kuyen-icon-theme";
   version = "0-unstable-2024-01-27";
 
