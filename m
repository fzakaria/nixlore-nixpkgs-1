From: =?utf-8?b?Q2lhcsOhbiBPJ0tlbGx5?= <okelly.ciaran@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update Zotero to 7.0.1
Date: Thu, 15 Aug 2024 14:02:58 +0000
Message-ID: <334869.patch.0e1510538367@nixpkgs.nixlore.dev>
In-Reply-To: <334869@nixpkgs.nixlore.dev>
References: <334869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334869/commits/0e1510538367525f1f41fa41538ae324068271e7
X-GitHub-Login: cokelly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/zotero/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/office/zotero/default.nix b/pkgs/applications/office/zotero/default.nix
index 1a71c08c1f87..3a43addcebb2 100644
--- a/pkgs/applications/office/zotero/default.nix
+++ b/pkgs/applications/office/zotero/default.nix
@@ -20,11 +20,11 @@
 
 stdenv.mkDerivation rec {
   pname = "zotero";
-  version = "7.0";
+  version = "7.0.1";
 
   src = fetchurl {
     url = "https://download.zotero.org/client/release/${version}/Zotero-${version}_linux-x86_64.tar.bz2";
-    hash = "sha256-0CAiK8HY/udup51zB6I2o4jvOHvSJGm+5JehHk8F/Io=";
+    hash = "sha256-4+Lz7nPHpUIYcgoiMqn6ac7wPuQb4lUDb9/+iqkuNPo=";
   };
 
   dontPatchELF = true;
