From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] etlegacy: use `makeBinaryWrapper`
Date: Mon, 01 Apr 2024 19:20:14 +0000
Message-ID: <300770.patch.76bc5b6eac56@nixpkgs.nixlore.dev>
In-Reply-To: <300770@nixpkgs.nixlore.dev>
References: <300770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300770/commits/76bc5b6eac5691561eb1d781c73d7a1243469ced
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/et/etlegacy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/et/etlegacy/package.nix b/pkgs/by-name/et/etlegacy/package.nix
index 97738da5587b..8e5c53eb0d2b 100644
--- a/pkgs/by-name/et/etlegacy/package.nix
+++ b/pkgs/by-name/et/etlegacy/package.nix
@@ -6,7 +6,7 @@
 , cjson
 , cmake
 , git
-, makeWrapper
+, makeBinaryWrapper
 , unzip
 , curl
 , freetype
@@ -71,7 +71,7 @@ stdenv.mkDerivation {
     cmake
     fakeGit
     git
-    makeWrapper
+    makeBinaryWrapper
     unzip
   ];
 
