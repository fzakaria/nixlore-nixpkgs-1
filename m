From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] clickable: Add Lomiri team to maintainers
Date: Sat, 29 Jun 2024 12:57:40 +0000
Message-ID: <323368.patch.1b5cf9d0be7e@nixpkgs.nixlore.dev>
In-Reply-To: <323368@nixpkgs.nixlore.dev>
References: <323368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323368/commits/1b5cf9d0be7eddbb19ab6971f2d4872c814bb854
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I need it quite frequently to test submissions to upstream, might as well help out.
---
 pkgs/by-name/cl/clickable/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cl/clickable/package.nix b/pkgs/by-name/cl/clickable/package.nix
index dc03acd70b36..8871a996b3fe 100644
--- a/pkgs/by-name/cl/clickable/package.nix
+++ b/pkgs/by-name/cl/clickable/package.nix
@@ -73,6 +73,6 @@ python3Packages.buildPythonApplication rec {
     homepage = "https://clickable-ut.dev";
     changelog = "https://clickable-ut.dev/en/latest/changelog.html";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ ilyakooo0 ];
+    maintainers = lib.teams.lomiri.members ++ (with lib.maintainers; [ ilyakooo0 ]);
   };
 }
