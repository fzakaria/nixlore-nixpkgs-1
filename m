From: "Mephist0phel3s" <alaskandrifter49@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] s
Date: Sat, 11 Jan 2025 17:31:43 +0000
Message-ID: <372991.patch.eae677d0cf35@nixpkgs.nixlore.dev>
In-Reply-To: <372991@nixpkgs.nixlore.dev>
References: <372991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372991/commits/eae677d0cf35d2fba39a1d20a8e5ffb8b48e6442
X-GitHub-Login: Mephist0phel3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9be70ad9ea3d..b345143f36ef 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13501,7 +13501,7 @@ with pkgs;
 
   bluejeans-gui = callPackage ../applications/networking/instant-messengers/bluejeans { };
 
-  electron-wrapper = callPackage ../applications/networking/instant-messengers/electron-wrapper.nix {};
+  electron-wrapper = callPackage ../applications/networking/instant-messengers/electron-wrapper/electron-wrapper.nix {};
 
   bottles = callPackage ../applications/misc/bottles/fhsenv.nix { };
 
