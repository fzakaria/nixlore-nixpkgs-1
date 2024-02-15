From: "annalee" <150648636+a-n-n-a-l-e-e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plumber: remove unneeded compile flag
Date: Thu, 15 Feb 2024 06:53:36 +0000
Message-ID: <288970.patch.0c6a93e45b4d@nixpkgs.nixlore.dev>
In-Reply-To: <288970@nixpkgs.nixlore.dev>
References: <288970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288970/commits/0c6a93e45b4d0e562c4a3cf91952200bc196ccb6
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plumber/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/pl/plumber/package.nix b/pkgs/by-name/pl/plumber/package.nix
index b786fb65c8e1..542af243b431 100644
--- a/pkgs/by-name/pl/plumber/package.nix
+++ b/pkgs/by-name/pl/plumber/package.nix
@@ -22,8 +22,6 @@ buildGoModule rec {
     "-s"
     "-w"
     "-X github.com/streamdal/plumber/options.VERSION=${version}"
-    # remove once module in go.mod is renamed to github.com/batchcorp/streamdal
-    "-X github.com/batchcorp/plumber/options.VERSION=${version}"
   ];
 
   meta = with lib; {
