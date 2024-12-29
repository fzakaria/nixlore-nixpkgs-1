From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rpcs3: 0.0.34-17206-9d4ff13c2 -> 0.0.34-17265-418a99a62
Date: Sun, 29 Dec 2024 03:57:24 +0000
Message-ID: <368991.patch.ff583bace901@nixpkgs.nixlore.dev>
In-Reply-To: <368991@nixpkgs.nixlore.dev>
References: <368991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368991/commits/ff583bace901067fcae5237980888e3e17dbe2f6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rp/rpcs3/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/rp/rpcs3/package.nix b/pkgs/by-name/rp/rpcs3/package.nix
index a74b4b9b0cc2..07b0de1f7933 100644
--- a/pkgs/by-name/rp/rpcs3/package.nix
+++ b/pkgs/by-name/rp/rpcs3/package.nix
@@ -34,10 +34,10 @@
 
 let
   # Keep these separate so the update script can regex them
-  rpcs3GitVersion = "17206-9d4ff13c2";
-  rpcs3Version = "0.0.34-17206-9d4ff13c2";
-  rpcs3Revision = "9d4ff13c2bbcb85d8fa63b479d0f4c28f9472147";
-  rpcs3Hash = "sha256-FZItMeClPxwzwLVH5YPLV7NQZ5kFn6SjdduMI9P2kWQ=";
+  rpcs3GitVersion = "17265-418a99a62";
+  rpcs3Version = "0.0.34-17265-418a99a62";
+  rpcs3Revision = "418a99a62b814b7f831072610c9e7d7b5e90610c";
+  rpcs3Hash = "sha256-NN7gEtt/18JCAHFZNQ8OqpATWx50qXda2Kk7NVq5T9Y=";
 
   inherit (qt6Packages)
     qtbase
