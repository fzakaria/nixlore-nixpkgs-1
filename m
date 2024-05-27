From: "luoch" <toluochx@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dbeaver-bin: add `wrapGAppsHook3`
Date: Mon, 27 May 2024 07:39:19 +0000
Message-ID: <315027.patch.4082d7e1153e@nixpkgs.nixlore.dev>
In-Reply-To: <315027@nixpkgs.nixlore.dev>
References: <315027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315027/commits/4082d7e1153ec015299bda271c5909eef476ea42
X-GitHub-Login: git-aven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/db/dbeaver-bin/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/db/dbeaver-bin/package.nix b/pkgs/by-name/db/dbeaver-bin/package.nix
index c4998ec7ce90..4f516930c313 100644
--- a/pkgs/by-name/db/dbeaver-bin/package.nix
+++ b/pkgs/by-name/db/dbeaver-bin/package.nix
@@ -5,6 +5,7 @@
 , openjdk17
 , gnused
 , autoPatchelfHook
+, wrapGAppsHook3
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -15,6 +16,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     makeWrapper
     gnused
     autoPatchelfHook
+    wrapGAppsHook3
   ];
 
   src =
