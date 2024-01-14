From: "Angel J" <78835633+Iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/24] Update default.nix
Date: Sun, 14 Jan 2024 06:28:17 +0000
Message-ID: <280874.patch.10c1140ba4c9@nixpkgs.nixlore.dev>
In-Reply-To: <280874@nixpkgs.nixlore.dev>
References: <280874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280874/commits/10c1140ba4c93e725206d51277a3838c6538a175
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

remove gtk3
---
 pkgs/data/icons/antu-icon-theme/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/data/icons/antu-icon-theme/default.nix b/pkgs/data/icons/antu-icon-theme/default.nix
index 37e0eddf5f69..e420512063dd 100644
--- a/pkgs/data/icons/antu-icon-theme/default.nix
+++ b/pkgs/data/icons/antu-icon-theme/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenvNoCC, fetchFromGitLab, gtk3 }:
+{ lib, stdenvNoCC, fetchFromGitLab }:
 
 stdenvNoCC.mkDerivation rec {
   pname = "antu-icon-theme";
