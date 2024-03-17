From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] etlegacy: use `makeBinaryWrapper`
Date: Sun, 17 Mar 2024 17:42:14 +0000
Message-ID: <296713.patch.72f0780e4eb9@nixpkgs.nixlore.dev>
In-Reply-To: <296713@nixpkgs.nixlore.dev>
References: <296713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296713/commits/72f0780e4eb942fc3976cfaa2b1d45fb7ee0cd29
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
 
