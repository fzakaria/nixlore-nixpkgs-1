From: "mihem" <46907494+mihem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchurl/mirrors: replace unreachable bioconductor.jp with bioconductor.org
Date: Sat, 12 Dec 2026 15:41:44 +0000
Message-ID: <601405.patch.92cb722146cc@nixpkgs.nixlore.dev>
In-Reply-To: <601405@nixpkgs.nixlore.dev>
References: <601405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601405/commits/92cb722146cc17c059488bd44bad0720b374eb60
X-GitHub-Login: mihem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/build-support/fetchurl/mirrors.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchurl/mirrors.nix b/pkgs/build-support/fetchurl/mirrors.nix
index 282eb60f863c..f88aaf4ffc4d 100644
--- a/pkgs/build-support/fetchurl/mirrors.nix
+++ b/pkgs/build-support/fetchurl/mirrors.nix
@@ -35,9 +35,10 @@
     # http://bioconductor.fmrp.usp.br/
     # http://mirror.aarnet.edu.au/pub/bioconductor/
     # http://watson.nci.nih.gov/bioc_mirror/
+    # http://bioconductor.jp/packages/
     "https://bioconductor.statistik.tu-dortmund.de/packages/"
     "https://mirrors.ustc.edu.cn/bioc/"
-    "http://bioconductor.jp/packages/"
+    "https://bioconductor.org/packages/"
   ];
 
   # CRAN mirrors
