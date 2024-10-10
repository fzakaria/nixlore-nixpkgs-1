From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 075/100] darwin.libtapi: add to darwin-aliases.nix
Date: Thu, 10 Oct 2024 22:38:25 +0000
Message-ID: <347814.patch.b8be4c4e6de5@nixpkgs.nixlore.dev>
In-Reply-To: <347814@nixpkgs.nixlore.dev>
References: <347814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347814/commits/b8be4c4e6de535811cd47bffa139f2161d681cc0
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/darwin-packages.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
index 8c7fa67e5204..dc36e41c7673 100644
--- a/pkgs/top-level/darwin-packages.nix
+++ b/pkgs/top-level/darwin-packages.nix
@@ -231,8 +231,6 @@ impure-cmds // appleSourcePackages // stubs // {
   # As the name says, this is broken, but I don't want to lose it since it's a direction we want to go in
   # libdispatch-broken = callPackage ../os-specific/darwin/swift-corelibs/libdispatch.nix { };
 
-  libtapi = pkgs.libtapi;
-
   ios-deploy = callPackage ../os-specific/darwin/ios-deploy {};
 
   discrete-scroll = callPackage ../os-specific/darwin/discrete-scroll { };
