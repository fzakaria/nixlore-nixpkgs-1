From: "x123" <x123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] borgmatic: add x123 as maintainer
Date: Thu, 04 Jul 2024 20:27:46 +0000
Message-ID: <324664.patch.3628e4f3e903@nixpkgs.nixlore.dev>
In-Reply-To: <324664@nixpkgs.nixlore.dev>
References: <324664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324664/commits/3628e4f3e903dbb60431b70f1f4c9f93e720dc39
X-GitHub-Login: x123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/backup/borgmatic/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/backup/borgmatic/default.nix b/pkgs/tools/backup/borgmatic/default.nix
index 66be3a16511a..f3a895f0c42d 100644
--- a/pkgs/tools/backup/borgmatic/default.nix
+++ b/pkgs/tools/backup/borgmatic/default.nix
@@ -77,6 +77,6 @@ python3Packages.buildPythonApplication rec {
     homepage = "https://torsion.org/borgmatic/";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ imlonghao ];
+    maintainers = with lib.maintainers; [ imlonghao x123 ];
   };
 }
