From: "Nadir Ishiguro" <23151917+nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pcloud: 1.14.11 -> 1.14.12
Date: Wed, 30 Apr 2025 15:00:37 +0000
Message-ID: <403077.patch.b79f0613a754@nixpkgs.nixlore.dev>
In-Reply-To: <403077@nixpkgs.nixlore.dev>
References: <403077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403077/commits/b79f0613a754538b5a9e5a4576a97b33b95b36ef
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://www.pcloud.com/release-notes/linux.html:
  - Bug fixing & stability improvements.
---
 pkgs/by-name/pc/pcloud/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pc/pcloud/package.nix b/pkgs/by-name/pc/pcloud/package.nix
index 9add368f7738..fde6306795db 100644
--- a/pkgs/by-name/pc/pcloud/package.nix
+++ b/pkgs/by-name/pc/pcloud/package.nix
@@ -39,13 +39,13 @@
 
 let
   pname = "pcloud";
-  version = "1.14.11";
-  code = "XZQRe85ZLPTV99jSGRkmdR9ET2xzqHYeABBX";
+  version = "1.14.12";
+  code = "XZcIVb5ZhHzMumagTOBxWWhbjhyv0bN7oPKk";
 
   # Archive link's codes: https://www.pcloud.com/release-notes/linux.html
   src = fetchzip {
     url = "https://api.pcloud.com/getpubzip?code=${code}&filename=pcloud-${version}.zip";
-    hash = "sha256-fqC6cQYfmtwBfnXsKNXbHQ1jB6xPXleCcfi2DV5AtLw=";
+    hash = "sha256-SwwaMGORtgW7tzkaZY4hyR001Rw7qRDlMyzdBbC1nUQ=";
   };
 
   appimageContents = appimageTools.extractType2 {
