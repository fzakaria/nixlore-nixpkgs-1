From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spotdl: 4.2.8 -> 4.2.10
Date: Tue, 03 Dec 2024 04:58:44 +0000
Message-ID: <361322.patch.d6af3b31b3da@nixpkgs.nixlore.dev>
In-Reply-To: <361322@nixpkgs.nixlore.dev>
References: <361322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361322/commits/d6af3b31b3da139f960cd80fd1ad3631f28c563e
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spotdl/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sp/spotdl/package.nix b/pkgs/by-name/sp/spotdl/package.nix
index e7ced0c1e9d4..579f986ea8cd 100644
--- a/pkgs/by-name/sp/spotdl/package.nix
+++ b/pkgs/by-name/sp/spotdl/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "spotdl";
-  version = "4.2.8";
+  version = "4.2.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "spotDL";
     repo = "spotify-downloader";
     rev = "refs/tags/v${version}";
-    hash = "sha256-1NPYMyiYWWpiGlr80IcILcC1nI8zkmf7+aA+mqwSAU0=";
+    hash = "sha256-F97g5AhyXXYEICb/0RcfVPype8PVfFAKFEX0Xyg1QoI=";
   };
 
   build-system = with python3.pkgs; [ poetry-core ];
@@ -36,6 +36,7 @@ python3.pkgs.buildPythonApplication rec {
     spotipy
     syncedlyrics
     uvicorn
+    websockets
     yt-dlp
     ytmusicapi
   ] ++ python-slugify.optional-dependencies.unidecode;
