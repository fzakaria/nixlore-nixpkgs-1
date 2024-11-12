From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages.icicles: 0-unstable-2023-07-27 -> 0-unstable-2024-10-29
Date: Tue, 12 Nov 2024 20:39:59 +0000
Message-ID: <355510.patch.78fadb1e3250@nixpkgs.nixlore.dev>
In-Reply-To: <355510@nixpkgs.nixlore.dev>
References: <355510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355510/commits/78fadb1e32500c5f78fe5a1ed0772b5e5f0a100a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../elisp-packages/manual-packages/icicles/package.nix      | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/icicles/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/icicles/package.nix
index 59b584d9f9c8..74f0b3bfeee8 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/icicles/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/icicles/package.nix
@@ -7,13 +7,13 @@
 
 melpaBuild {
   pname = "icicles";
-  version = "0-unstable-2023-07-27";
+  version = "0-unstable-2024-10-29";
 
   src = fetchFromGitHub {
     owner = "emacsmirror";
     repo = "icicles";
-    rev = "dfc1d9caf1b5156567292c9548547a2975a841bc";
-    hash = "sha256-Xbt0D9EgmvN1hDTeLbdxq1ARHObj8M4GfH2sbFILRTI=";
+    rev = "1c817db03aa32ef92d99661abc5e83da3188ab56";
+    hash = "sha256-pH4FQuAnYf8eNiwiLl+OOOxzdecrncay6TcHjNG16sk=";
   };
 
   passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
