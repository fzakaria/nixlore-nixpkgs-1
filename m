From: "Johannes Arnold" <johannes@rnold.online>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qidi-slicer-bin: remove unused argument
Date: Mon, 06 Jan 2025 07:24:47 +0000
Message-ID: <371358.patch.a220c0ff59c3@nixpkgs.nixlore.dev>
In-Reply-To: <371358@nixpkgs.nixlore.dev>
References: <371358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371358/commits/a220c0ff59c3551ceb63e7c3df097ad32f63d313
X-GitHub-Login: j0hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qi/qidi-slicer-bin/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/qi/qidi-slicer-bin/package.nix b/pkgs/by-name/qi/qidi-slicer-bin/package.nix
index 010fa233ae0c..416f4e4b22e5 100644
--- a/pkgs/by-name/qi/qidi-slicer-bin/package.nix
+++ b/pkgs/by-name/qi/qidi-slicer-bin/package.nix
@@ -4,7 +4,6 @@
   webkitgtk_4_1,
   libsoup_3,
   lib,
-  hicolor-icon-theme,
 }:
 let
   pname = "qidi-slicer";
