From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "labels: add backport label for automatic browser updates"
Date: Mon, 05 May 2025 15:57:25 +0000
Message-ID: <404405.patch.12a7f0121150@nixpkgs.nixlore.dev>
In-Reply-To: <404405@nixpkgs.nixlore.dev>
References: <404405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404405/commits/12a7f01211501869bad6939789e6266d535d29df
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 189dd476d41f5677e4538526577e72a76a2701c3.
---
 .github/labeler-no-sync.yml | 33 ---------------------------------
 1 file changed, 33 deletions(-)

diff --git a/.github/labeler-no-sync.yml b/.github/labeler-no-sync.yml
index 013156bf26a3..f47b3aaece59 100644
--- a/.github/labeler-no-sync.yml
+++ b/.github/labeler-no-sync.yml
@@ -28,38 +28,5 @@
       - any-glob-to-any-file:
         - .github/workflows/*
         - ci/**/*.*
-  - all:
-    - head-branch:
-      # r-ryantm's branches have this prefix.
-      - ^auto-update/
-    - changed-files:
-      - any-glob-to-any-file:
-        # Browser updates should always be backported.
-        - pkgs/applications/kde/angelfish.nix
-        - pkgs/applications/kde/falkon.nix
-        - pkgs/applications/kde/konqueror.nix
-        - pkgs/applications/networking/browsers/**/*
-        - pkgs/by-name/br/brave/**/*
-        # Added in December 2024, uncomment for 25.05
-        # - pkgs/by-name/ca/catalyst-browser/**/*
-        - pkgs/by-name/ch/chawan/**/*
-        - pkgs/by-name/di/dillo-plus/**/*
-        - pkgs/by-name/di/dillo/**/*
-        - pkgs/by-name/ed/edbrowse/**/*
-        - pkgs/by-name/ep/epiphany/**/*
-        - pkgs/by-name/go/google-chrome/**/*
-        - pkgs/by-name/ly/lynx/**/*
-        - pkgs/by-name/mi/microsoft-edge/**/*
-        - pkgs/by-name/mi/midori-unwrapped/**/*
-        - pkgs/by-name/mu/mullvad-browser/**/*
-        - pkgs/by-name/op/opera/**/*
-        - pkgs/by-name/to/tor-browser/**/*
-        - pkgs/by-name/vi/vimb-unwrapped/**/*
-        - pkgs/by-name/w3/w3m/**/*
-        - pkgs/desktops/lomiri/applications/morph-browser/**/*
-        - pkgs/development/libraries/webkitgtk/**/*
-        - pkgs/kde/gear/angelfish/**/*
-        - pkgs/kde/gear/falkon/**/*
-        - pkgs/kde/gear/konqueror/**/*
 
 # keep-sorted end
