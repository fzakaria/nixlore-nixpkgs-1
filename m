From: "Eveeifyeve" <88671402+Eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] eww: renamed mainprogram
Date: Fri, 01 Nov 2024 10:53:41 +0000
Message-ID: <352836.patch.dfe0572495c3@nixpkgs.nixlore.dev>
In-Reply-To: <352836@nixpkgs.nixlore.dev>
References: <352836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352836/commits/dfe0572495c31aa16fe53875884ddf52c64395f7
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Masum Reza <50095635+JohnRTitor@users.noreply.github.com>
---
 pkgs/by-name/sk/skeditor/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sk/skeditor/package.nix b/pkgs/by-name/sk/skeditor/package.nix
index 1e71491844bc..337122b218e7 100644
--- a/pkgs/by-name/sk/skeditor/package.nix
+++ b/pkgs/by-name/sk/skeditor/package.nix
@@ -38,7 +38,7 @@ buildDotnetModule rec {
     (makeDesktopItem {
       name = pname;
       desktopName = "SkEditor";
-      exec = meta.main-program;
+      exec = meta.mainProgram;
       icon = "SkEditor";
       startupWMClass = "SkEditor";
       genericName = "Skript Editor";
@@ -62,7 +62,7 @@ buildDotnetModule rec {
     homepage = "https://github.com/SkEditorTeam/SkEditor";
     changelog = "https://github.com/SkEditorTeam/SkEditor/releases/tag/v${version}";
     license = lib.licenses.mit;
-    main-program = "SkEditor";
+    mainProgram = "SkEditor";
     maintainers = with lib.maintainers; [ eveeifyeve ];
   };
 }
