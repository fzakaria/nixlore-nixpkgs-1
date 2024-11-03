From: "G6KG" <g66ktvhome@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] Fix EditorConfig formatting for sublist3r
Date: Sun, 03 Nov 2024 13:42:29 +0000
Message-ID: <353380.patch.bae08ab0376c@nixpkgs.nixlore.dev>
In-Reply-To: <353380@nixpkgs.nixlore.dev>
References: <353380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353380/commits/bae08ab0376c345a29cfef6585c24f7fa5b3d56c
X-GitHub-Login: PNP-MA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b49491f9d58c..2524d5cbfa7d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -249,8 +249,6 @@ with pkgs;
 
   aesfix = callPackage ../tools/security/aesfix { };
  
- sublist3r = callPackage ../tools/networking/sublist3r { };
-
   aeskeyfind = callPackage ../tools/security/aeskeyfind { };
 
   alterx = callPackage ../tools/security/alterx { };
@@ -258,6 +256,8 @@ with pkgs;
   altserver-linux = callPackage ../tools/misc/altserver-linux { };
 
   archipelago-minecraft = callPackage ../by-name/ar/archipelago/package.nix { extraPackages = [jdk17]; };
+ 
+  sublist3r = callPackage ./../by-name/su/sublist3r/package.nix { /* ... */ };
 
   asciicam = callPackage ../applications/video/asciicam { };
 
