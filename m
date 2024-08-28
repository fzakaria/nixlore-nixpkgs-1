From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: srgom from meta.maintainers
Date: Wed, 28 Aug 2024 12:53:39 +0000
Message-ID: <337930.patch.c84bb565cefd@nixpkgs.nixlore.dev>
In-Reply-To: <337930@nixpkgs.nixlore.dev>
References: <337930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337930/commits/c84bb565cefdb02af9367a17f43052a9dbf000d2
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The github account has been inactive for 4+ years so I have no hope that
the person is coming back.
---
 pkgs/applications/system/qjournalctl/default.nix | 2 +-
 pkgs/tools/typesetting/tex/pplatex/default.nix   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/system/qjournalctl/default.nix b/pkgs/applications/system/qjournalctl/default.nix
index 5c8714677ad9..fc80c3f69df8 100644
--- a/pkgs/applications/system/qjournalctl/default.nix
+++ b/pkgs/applications/system/qjournalctl/default.nix
@@ -40,6 +40,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/pentix/qjournalctl";
     license = licenses.gpl3Only;
     platforms = platforms.all;
-    maintainers = with maintainers; [ srgom romildo ];
+    maintainers = with maintainers; [ romildo ];
   };
 }
diff --git a/pkgs/tools/typesetting/tex/pplatex/default.nix b/pkgs/tools/typesetting/tex/pplatex/default.nix
index 367daa9450fc..7bd1e4d0eb1e 100644
--- a/pkgs/tools/typesetting/tex/pplatex/default.nix
+++ b/pkgs/tools/typesetting/tex/pplatex/default.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "pplatex";
     homepage = "https://github.com/stefanhepp/pplatex";
     license = licenses.gpl3Plus;
-    maintainers = [ maintainers.srgom maintainers.doronbehar ];
+    maintainers = [ maintainers.doronbehar ];
     platforms = platforms.unix;
   };
 })
