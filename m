From: "Federico Ravasio" <ravasio.federico@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openfoam-com: add 2406
Date: Mon, 22 Jul 2024 18:10:32 +0000
Message-ID: <329213.patch.5ee46705af97@nixpkgs.nixlore.dev>
In-Reply-To: <329213@nixpkgs.nixlore.dev>
References: <329213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329213/commits/5ee46705af97c806817aa41dbb2914a4bf431ee3
X-GitHub-Login: razielgn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openfoam-com/2406.nix | 6 ++++++
 pkgs/top-level/all-packages.nix       | 1 +
 2 files changed, 7 insertions(+)
 create mode 100644 pkgs/by-name/op/openfoam-com/2406.nix

diff --git a/pkgs/by-name/op/openfoam-com/2406.nix b/pkgs/by-name/op/openfoam-com/2406.nix
new file mode 100644
index 000000000000..fbfebaa35e48
--- /dev/null
+++ b/pkgs/by-name/op/openfoam-com/2406.nix
@@ -0,0 +1,6 @@
+{ callPackage }:
+callPackage ./generic.nix {
+  version = "2406";
+  sourceRev = "9bfe826442fb28281cc60b4e78f207952ba0f122"; # from maintenance-v2406 branch
+  sourceHash = "sha256-usreUuSkEDGAuAN3tnpeTLrhHpc8RMFz6Zk0FMy4KUY=";
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8439bb34140c..287f37de1adb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18350,4 +18350,5 @@ with pkgs;
   };
 
   openfoam-com_2412 = callPackage ./../by-name/op/openfoam-com/2412.nix { };
+  openfoam-com_2406 = callPackage ./../by-name/op/openfoam-com/2406.nix { };
 }
