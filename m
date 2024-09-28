From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whitesur-kde: 2022-05-01-unstable-2024-09-10 -> 2022-05-01-unstable-2024-09-26
Date: Sat, 28 Sep 2024 12:10:09 +0000
Message-ID: <345080.patch.c2669d4470ef@nixpkgs.nixlore.dev>
In-Reply-To: <345080@nixpkgs.nixlore.dev>
References: <345080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345080/commits/c2669d4470efa5635d444dd6a9d5eee89a8d8825
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/themes/whitesur-kde/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/data/themes/whitesur-kde/default.nix b/pkgs/data/themes/whitesur-kde/default.nix
index d49402560a5b..299e4c89a131 100644
--- a/pkgs/data/themes/whitesur-kde/default.nix
+++ b/pkgs/data/themes/whitesur-kde/default.nix
@@ -8,13 +8,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "whitesur-kde";
-  version = "2022-05-01-unstable-2024-09-10";
+  version = "2022-05-01-unstable-2024-09-26";
 
   src = fetchFromGitHub {
     owner = "vinceliuice";
     repo = "whitesur-kde";
-    rev = "3d80dc97fd3008c4648937f8d7e39014f874a7eb";
-    hash = "sha256-jkK15evuYi1x+9MMERlp/F4O2AxQPHdrm4qBlzIPROM=";
+    rev = "8cbb617049ad79ecff63eb62770d360b73fed656";
+    hash = "sha256-uNRO/r8kJByS4BDq0jXth+y0rg3GtGsbXoNLOZHpuNU=";
   };
 
   # Propagate sddm theme dependencies to user env otherwise sddm does
