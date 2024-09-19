From: "LuoChen" <luochen1990@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] rime-ice: rm unused files
Date: Thu, 19 Sep 2024 02:46:43 +0000
Message-ID: <342933.patch.c3d1a18e9275@nixpkgs.nixlore.dev>
In-Reply-To: <342933@nixpkgs.nixlore.dev>
References: <342933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342933/commits/c3d1a18e92757108a3fd4cf95d343deb52aa26af
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/rime-ice/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ri/rime-ice/package.nix b/pkgs/by-name/ri/rime-ice/package.nix
index d18a729e0346..e9917cea8e9c 100644
--- a/pkgs/by-name/ri/rime-ice/package.nix
+++ b/pkgs/by-name/ri/rime-ice/package.nix
@@ -19,6 +19,8 @@ stdenvNoCC.mkDerivation {
   installPhase = ''
     mkdir -p $out/share/rime-data
     rm -rf ./others
+    rm -rf ./.github
+    rm squirrel.yaml weasel.yaml
     cp -r ./* $out/share/rime-data
   '';
 
