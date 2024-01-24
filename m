From: "Filip Czaplicki" <github@starsep.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gol: update license to agpl3Only
Date: Wed, 24 Jan 2024 16:30:57 +0000
Message-ID: <283537.patch.8f14125d9271@nixpkgs.nixlore.dev>
In-Reply-To: <283537@nixpkgs.nixlore.dev>
References: <283537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283537/commits/8f14125d92717205464f3a709c242ffd2a856198
X-GitHub-Login: starsep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gol/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/gol/package.nix b/pkgs/by-name/go/gol/package.nix
index 55ebc7b4ffea..bb0a407ad6af 100644
--- a/pkgs/by-name/go/gol/package.nix
+++ b/pkgs/by-name/go/gol/package.nix
@@ -37,7 +37,7 @@ maven.buildMavenPackage rec {
       - perform GOQL queries and export the results in a variety of formats.
     '';
     homepage = "https://docs.geodesk.com/gol";
-    license = licenses.agpl3;
+    license = licenses.agpl3Only;
     maintainers = [ maintainers.starsep ];
     platforms = platforms.all;
   };
