From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/20] openexr: change default 2 -> 3
Date: Sat, 06 Jan 2024 03:19:48 +0000
Message-ID: <279061.patch.e86b03488594@nixpkgs.nixlore.dev>
In-Reply-To: <279061@nixpkgs.nixlore.dev>
References: <279061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279061/commits/e86b03488594a8ea3198f55214b709581f14394c
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b49f93767b34..a353ecb7a85b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24361,7 +24361,7 @@ with pkgs;
 
   imath = callPackage ../development/libraries/imath { };
 
-  openexr = openexr_2;
+  openexr = openexr_3;
   openexr_3 = callPackage ../development/libraries/openexr/3.nix { };
 
   openexrid-unstable = callPackage ../development/libraries/openexrid-unstable { };
