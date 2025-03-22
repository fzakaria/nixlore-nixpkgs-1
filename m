From: "Patryk Wychowaniec" <pwychowaniec@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pcloud: 1.14.10 -> 1.14.11
Date: Sat, 22 Mar 2025 12:50:41 +0000
Message-ID: <392085.patch.629182c27dc7@nixpkgs.nixlore.dev>
In-Reply-To: <392085@nixpkgs.nixlore.dev>
References: <392085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392085/commits/629182c27dc7812c9586b9e3d1f00c0f755a737b
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pc/pcloud/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pc/pcloud/package.nix b/pkgs/by-name/pc/pcloud/package.nix
index 351a2e6af053..9add368f7738 100644
--- a/pkgs/by-name/pc/pcloud/package.nix
+++ b/pkgs/by-name/pc/pcloud/package.nix
@@ -39,13 +39,13 @@
 
 let
   pname = "pcloud";
-  version = "1.14.10";
-  code = "XZLHKH5Z2KieO7jdb34LVHFY8okPD8bpqXM7";
+  version = "1.14.11";
+  code = "XZQRe85ZLPTV99jSGRkmdR9ET2xzqHYeABBX";
 
   # Archive link's codes: https://www.pcloud.com/release-notes/linux.html
   src = fetchzip {
     url = "https://api.pcloud.com/getpubzip?code=${code}&filename=pcloud-${version}.zip";
-    hash = "sha256-yIsUScXGmIoZc1Mawq/SVrpJWMYFn1G/ovukLWMYVa8=";
+    hash = "sha256-fqC6cQYfmtwBfnXsKNXbHQ1jB6xPXleCcfi2DV5AtLw=";
   };
 
   appimageContents = appimageTools.extractType2 {
