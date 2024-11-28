From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] conda: 4.11.0 -> 24.9.2
Date: Thu, 28 Nov 2024 18:10:44 +0000
Message-ID: <359910.patch.3b413d302ee8@nixpkgs.nixlore.dev>
In-Reply-To: <359910@nixpkgs.nixlore.dev>
References: <359910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359910/commits/3b413d302ee8b4a293debde1e2a3ec9604accaae
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/conda/package.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/co/conda/package.nix b/pkgs/by-name/co/conda/package.nix
index 3663fc6858f4..00b55b26ab5c 100644
--- a/pkgs/by-name/co/conda/package.nix
+++ b/pkgs/by-name/co/conda/package.nix
@@ -43,10 +43,10 @@
 # $ conda-shell
 # $ conda install spyder
 let
-  version = "4.11.0";
+  version = "24.9.2";
   src = fetchurl {
-    url = "https://repo.continuum.io/miniconda/Miniconda3-py39_${version}-Linux-x86_64.sh";
-    sha256 = "sha256-TunDqlMynNemO0mHfAurtJsZt+WvKYB7eTp2vbHTYrQ=";
+    url = "https://repo.anaconda.com/miniconda/Miniconda3-py312_${version}-0-Linux-x86_64.sh";
+    hash = "sha256-jZNrpgAwDgjso9h03uiMYcbzkwNZeytmuu5Ur097QSI=";
   };
   conda = (
     let
@@ -116,9 +116,6 @@ buildFHSEnv {
     homepage = "https://conda.io/";
     platforms = lib.platforms.linux;
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [
-      jluttine
-      bhipple
-    ];
+    maintainers = with lib.maintainers; [ jluttine ];
   };
 }
