From: "luoch" <toluochx@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dbeaver-bin: add `wrapGAppsHook3`
Date: Tue, 28 May 2024 08:52:01 +0000
Message-ID: <315299.patch.9c8cced0fa7a@nixpkgs.nixlore.dev>
In-Reply-To: <315299@nixpkgs.nixlore.dev>
References: <315299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315299/commits/9c8cced0fa7aab570f71f1736375223c4682e3d2
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4082d7e1153ec015299bda271c5909eef476ea42)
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
