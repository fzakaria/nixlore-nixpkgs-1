From: "Konstantin Bogdanov" <var1able@var1able.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zfs-replicate: 3.2.13 -> 4.0.0
Date: Sun, 24 Nov 2024 23:00:39 +0000
Message-ID: <358841.patch.ca4419dfde56@nixpkgs.nixlore.dev>
In-Reply-To: <358841@nixpkgs.nixlore.dev>
References: <358841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358841/commits/ca4419dfde56eddcea92982695ca5b6dcb34f132
X-GitHub-Login: thevar1able
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/backup/zfs-replicate/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/backup/zfs-replicate/default.nix b/pkgs/tools/backup/zfs-replicate/default.nix
index 72a41a53cdfe..210355b700a6 100644
--- a/pkgs/tools/backup/zfs-replicate/default.nix
+++ b/pkgs/tools/backup/zfs-replicate/default.nix
@@ -11,12 +11,12 @@
 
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
