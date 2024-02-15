From: "aiotter" <git@aiotter.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] git-filter-repo: add maintainer
Date: Thu, 15 Feb 2024 09:39:12 +0000
Message-ID: <288999.patch.b1169e3fc680@nixpkgs.nixlore.dev>
In-Reply-To: <288999@nixpkgs.nixlore.dev>
References: <288999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288999/commits/b1169e3fc6800ec4e919623c4562109b9618ee4a
X-GitHub-Login: aiotter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/git-filter-repo/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/git-filter-repo/default.nix b/pkgs/development/python-modules/git-filter-repo/default.nix
index d56ec5603566..e19d3b05b83c 100644
--- a/pkgs/development/python-modules/git-filter-repo/default.nix
+++ b/pkgs/development/python-modules/git-filter-repo/default.nix
@@ -59,7 +59,7 @@ buildPythonPackage rec {
     description = "Quickly rewrite git repository history";
     homepage = "https://github.com/newren/git-filter-repo";
     license = with licenses; [ mit /* or */ gpl2Plus ];
-    maintainers = with maintainers; [ fab ];
+    maintainers = with maintainers; [ aiotter fab ];
   };
 
   passthru.updateScript = writeScript "update-${pname}" ''
