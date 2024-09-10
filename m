From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/by-name/tw/twilight-kde/package.nix
Date: Tue, 10 Sep 2024 01:40:13 +0000
Message-ID: <340903.patch.d4be6fd79c24@nixpkgs.nixlore.dev>
In-Reply-To: <340903@nixpkgs.nixlore.dev>
References: <340903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340903/commits/d4be6fd79c244983ccf5ea6ce09ace50085cf009
X-GitHub-Login: dretyuiop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tw/twilight-kde/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tw/twilight-kde/package.nix b/pkgs/by-name/tw/twilight-kde/package.nix
index 5e459103451f..5f0330d16fbf 100644
--- a/pkgs/by-name/tw/twilight-kde/package.nix
+++ b/pkgs/by-name/tw/twilight-kde/package.nix
@@ -7,7 +7,7 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "twilight-kde";
-  version = "0-unstable-2023-03-10";
+  version = "0-unstable-2023-03-09";
 
   src = fetchFromGitHub {
     owner = "yeyushengfan258";
