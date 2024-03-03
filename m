From: "Ben Kaylor" <41012641+KaylorBen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] Update all-packages.nix
Date: Sun, 03 Mar 2024 04:01:47 +0000
Message-ID: <292946.patch.27fa47e01f39@nixpkgs.nixlore.dev>
In-Reply-To: <292946@nixpkgs.nixlore.dev>
References: <292946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292946/commits/27fa47e01f39f6eb3422aa34f5312f2df5b1b3a8
X-GitHub-Login: KaylorBen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a971c8707bef..e0a5ba919e45 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8092,8 +8092,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
-  fflogs = callPackage ../games/fflogs { };
-
   ffsend = callPackage ../tools/misc/ffsend {
     inherit (darwin.apple_sdk.frameworks) Security AppKit;
   };
@@ -36955,6 +36953,8 @@ with pkgs;
 
   ezquake = callPackage ../games/ezquake { };
 
+  fflogs = callPackage ../games/fflogs { };
+
   freedroid = callPackage ../games/freedroid { };
 
   freedroidrpg = callPackage ../games/freedroidrpg { };
