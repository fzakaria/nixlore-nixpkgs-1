From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] electron: bump default version to v31
Date: Tue, 20 Aug 2024 08:02:20 +0000
Message-ID: <336018.patch.7347b30e1947@nixpkgs.nixlore.dev>
In-Reply-To: <336018@nixpkgs.nixlore.dev>
References: <336018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336018/commits/7347b30e1947dbbcac9b6d4cd5c324f82bd92718
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ac391d12fdad..ffe563b413e9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17979,8 +17979,8 @@ with pkgs;
   electron_29 = if lib.meta.availableOn stdenv.hostPlatform electron-source.electron_29 then electron-source.electron_29 else electron_29-bin;
   electron_30 = if lib.meta.availableOn stdenv.hostPlatform electron-source.electron_30 then electron-source.electron_30 else electron_30-bin;
   electron_31 = if lib.meta.availableOn stdenv.hostPlatform electron-source.electron_31 then electron-source.electron_31 else electron_31-bin;
-  electron = electron_29;
-  electron-bin = electron_29-bin;
+  electron = electron_31;
+  electron-bin = electron_31-bin;
 
   autobuild = callPackage ../development/tools/misc/autobuild { };
 
