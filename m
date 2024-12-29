From: "Konstantin Bogdanov" <var1able@var1able.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zfs-replicate: 3.2.13 -> 4.0.0
Date: Sun, 29 Dec 2024 05:05:45 +0000
Message-ID: <369002.patch.2fd80b4f9c6f@nixpkgs.nixlore.dev>
In-Reply-To: <369002@nixpkgs.nixlore.dev>
References: <369002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369002/commits/2fd80b4f9c6facb1faa1539e5439395f58cb7601
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ca4419dfde56eddcea92982695ca5b6dcb34f132)
---
 pkgs/tools/backup/zfs-replicate/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/backup/zfs-replicate/default.nix b/pkgs/tools/backup/zfs-replicate/default.nix
index e5231402d46f..37781400c15b 100644
--- a/pkgs/tools/backup/zfs-replicate/default.nix
+++ b/pkgs/tools/backup/zfs-replicate/default.nix
@@ -12,12 +12,12 @@
 
 buildPythonApplication rec {
   pname = "zfs_replicate";
-  version = "3.2.13";
+  version = "4.0.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-Xmg33bqs3gQJWqkCNiWYUem3o6XsxpfbHIVvLs/2D94=";
+    hash = "sha256-9WD2IW7GRxMF7hOa8HTI/+cuOjVaYMT4OnrYU/xFgME=";
   };
 
   nativeBuildInputs = [
