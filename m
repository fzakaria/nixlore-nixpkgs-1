From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] heroic-unwrapped: electron 32 -> electron 33
Date: Sat, 22 Feb 2025 18:19:23 +0000
Message-ID: <384308.patch.7e4bd98748e2@nixpkgs.nixlore.dev>
In-Reply-To: <384308@nixpkgs.nixlore.dev>
References: <384308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384308/commits/7e4bd98748e2cdb7268c2ca7fceda703d3ab1ef7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to build and run fine even though upstream hasn't updated.

(cherry picked from commit 0a43be0fee74beaba2ee3b821442e06b8abd514a)
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 998e4e8c5d0c..aafcc645393a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16736,7 +16736,7 @@ with pkgs;
 
   heroic-unwrapped = callPackage ../games/heroic {
     # Upstream uses EOL Electron 31.  Use next oldest version.
-    electron = electron_32;
+    electron = electron_33;
   };
 
   heroic = callPackage ../games/heroic/fhsenv.nix { };
