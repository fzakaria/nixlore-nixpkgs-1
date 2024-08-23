From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Fri, 23 Aug 2024 11:38:45 +0000
Message-ID: <336754.patch.2c6ed115122c@nixpkgs.nixlore.dev>
In-Reply-To: <336754@nixpkgs.nixlore.dev>
References: <336754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336754/commits/2c6ed115122c262a5a0b3b9592cb48d7d8b0e6c7
X-GitHub-Login: bb2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/gimx/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/gimx/default.nix b/pkgs/games/gimx/default.nix
index 078d0913a937..8f81ab09357d 100644
--- a/pkgs/games/gimx/default.nix
+++ b/pkgs/games/gimx/default.nix
@@ -13,10 +13,10 @@ in stdenv.mkDerivation rec {
   version = "8.0";
 
   src = fetchFromGitHub {
-    fetchSubmodules = true;
     owner = "matlo";
     repo = "GIMX";
     rev = "v${version}";
+    fetchSubmodules = true;
     hash = "sha256-BcFLdQgEAi6Sxyb5/P9YAIkmeXNZXrKcOa/6g817xQg=";
   };
 
