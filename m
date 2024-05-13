From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] {python312Packages.hclust2,python312Packages.phylophlan,python312Packages.metaphlan}: transition to fetchurl { tag = ...; ...}
Date: Mon, 13 May 2024 20:33:53 +0000
Message-ID: <311463.patch.ec84ccec8bb0@nixpkgs.nixlore.dev>
In-Reply-To: <311463@nixpkgs.nixlore.dev>
References: <311463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311463/commits/ec84ccec8bb091e581163066efc03bde20a51678
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hclust2/default.nix    | 2 +-
 pkgs/development/python-modules/metaphlan/default.nix  | 2 +-
 pkgs/development/python-modules/phylophlan/default.nix | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/hclust2/default.nix b/pkgs/development/python-modules/hclust2/default.nix
index dbbf524f0127..de4c76333531 100644
--- a/pkgs/development/python-modules/hclust2/default.nix
+++ b/pkgs/development/python-modules/hclust2/default.nix
@@ -20,7 +20,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "SegataLab";
     repo = "hclust2";
-    rev = "refs/tags/${version}";
+    tag = "version";
     hash = "sha256-xdS36Sfxg4bz5ztRbCdD3uq4Dx50E8n501ScMArjwso=";
   };
 
diff --git a/pkgs/development/python-modules/metaphlan/default.nix b/pkgs/development/python-modules/metaphlan/default.nix
index 3e0702cf2e0b..d40865606b79 100644
--- a/pkgs/development/python-modules/metaphlan/default.nix
+++ b/pkgs/development/python-modules/metaphlan/default.nix
@@ -30,7 +30,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "biobakery";
     repo = "MetaPhlAn";
-    rev = "refs/tags/${version}";
+    tag = version;
     hash = "sha256-+7K5gVLRUYSulMDLszlUsKbNLNg57le63wLPtl26D8c=";
   };
 
diff --git a/pkgs/development/python-modules/phylophlan/default.nix b/pkgs/development/python-modules/phylophlan/default.nix
index ee3b9d9f6fd4..5c90009cd6a8 100644
--- a/pkgs/development/python-modules/phylophlan/default.nix
+++ b/pkgs/development/python-modules/phylophlan/default.nix
@@ -23,7 +23,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "biobakery";
     repo = "phylophlan";
-    rev = "refs/tags/${version}";
+    tag = version;
     hash = "sha256-KlWKt2tH2lQBh/eQ2Hbcu2gXHEFfmFEc6LrybluxINc=";
   };
 
