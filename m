From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zfs-replicate: update pyproject format
Date: Mon, 12 Feb 2024 17:36:13 +0000
Message-ID: <288338.patch.94cce5766408@nixpkgs.nixlore.dev>
In-Reply-To: <288338@nixpkgs.nixlore.dev>
References: <288338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288338/commits/94cce57664084defbb9d955ab4a651a7c9c46cd0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Schütz <github@dotlambda.de>
---
 pkgs/tools/backup/zfs-replicate/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/backup/zfs-replicate/default.nix b/pkgs/tools/backup/zfs-replicate/default.nix
index d2b3c26ebf53..7405ccac2fe7 100644
--- a/pkgs/tools/backup/zfs-replicate/default.nix
+++ b/pkgs/tools/backup/zfs-replicate/default.nix
@@ -12,7 +12,7 @@
 buildPythonApplication rec {
   pname = "zfs_replicate";
   version = "3.2.7";
-  format = "pyproject";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
