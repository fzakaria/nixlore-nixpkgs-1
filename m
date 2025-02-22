From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages.straight: 0-unstable-2024-10-06 -> 0-unstable-2025-01-30
Date: Sat, 22 Feb 2025 06:54:01 +0000
Message-ID: <384163.patch.f187d33f25d9@nixpkgs.nixlore.dev>
In-Reply-To: <384163@nixpkgs.nixlore.dev>
References: <384163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384163/commits/f187d33f25d93fe2cad9ee4f89431368ad79a990
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../elisp-packages/manual-packages/straight/default.nix     | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/straight/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/straight/default.nix
index 983117569476..8161a1e68626 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/straight/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/straight/default.nix
@@ -8,13 +8,13 @@
 
 melpaBuild {
   pname = "straight";
-  version = "0-unstable-2024-10-06";
+  version = "0-unstable-2025-01-30";
 
   src = fetchFromGitHub {
     owner = "radian-software";
     repo = "straight.el";
-    rev = "33fb4695066781c634ff1c3c81ba96e880deccf7";
-    hash = "sha256-3NPVLTn0ka0RvSLXW9gDKam3xajp62/mLupc8uyatzo=";
+    rev = "44a866f28f3ded6bcd8bc79ddc73b8b5044de835";
+    hash = "sha256-riKagjhCn5NyTerw1WqGOn37TZNfmhPb7DS49TXw1CA=";
   };
 
   nativeBuildInputs = [ git ];
