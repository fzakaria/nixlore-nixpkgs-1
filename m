From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buffybox: 3.2.0-unstable-2024-11-10 -> 3.2.0-unstable-2024-12-09
Date: Tue, 10 Dec 2024 03:54:40 +0000
Message-ID: <363812.patch.41a475a07bc6@nixpkgs.nixlore.dev>
In-Reply-To: <363812@nixpkgs.nixlore.dev>
References: <363812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363812/commits/41a475a07bc6953a6e48763dc75e3434ccb4b328
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/buffybox/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bu/buffybox/package.nix b/pkgs/by-name/bu/buffybox/package.nix
index 8dcef1f1f0f4..e264825e97fe 100644
--- a/pkgs/by-name/bu/buffybox/package.nix
+++ b/pkgs/by-name/bu/buffybox/package.nix
@@ -15,15 +15,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "buffybox";
-  version = "3.2.0-unstable-2024-11-10";
+  version = "3.2.0-unstable-2024-12-09";
 
   src = fetchFromGitLab {
     domain = "gitlab.postmarketos.org";
     owner = "postmarketOS";
     repo = "buffybox";
     fetchSubmodules = true; # to use its vendored lvgl
-    rev = "07e324c17564cb9aab573259a8e0824a6806a751";
-    hash = "sha256-JY9WqtRjDsQf1UVFnM6oTwyAuhlJvrhcSNJdEZ0zIus=";
+    rev = "32f4837e836fbb0b820d68c74c3278c925369b04";
+    hash = "sha256-d9fa/Zqbm/+WMRmO0hBW83PCTDgaVOAxyRuSTItr9Xs=";
   };
 
   depsBuildBuild = [
