From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages.color-theme-solarized: remove color-theme dependency
Date: Thu, 25 Jul 2024 03:30:51 +0000
Message-ID: <329806.patch.8aa86c4650a3@nixpkgs.nixlore.dev>
In-Reply-To: <329806@nixpkgs.nixlore.dev>
References: <329806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329806/commits/8aa86c4650a34a33834dfc3ab406b03936f9d9ea
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual-packages/color-theme-solarized/default.nix          | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/color-theme-solarized/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/color-theme-solarized/default.nix
index f8ff5ef966d0..7c047fe32f4e 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/color-theme-solarized/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/color-theme-solarized/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  color-theme,
   fetchFromGitHub,
   melpaBuild,
   unstableGitUpdater,
@@ -17,8 +16,6 @@ melpaBuild {
     hash = "sha256-7E8r56dzfD06tsQEnqU5mWSbwz9x9QPbzken2J/fhlg=";
   };
 
-  packageRequires = [ color-theme ];
-
   passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
 
   meta = {
