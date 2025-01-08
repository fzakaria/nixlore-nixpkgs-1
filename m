From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rpcs3: 0.0.34-17265-418a99a62 -> 0.0.34-17323-92d070729
Date: Wed, 08 Jan 2025 05:45:53 +0000
Message-ID: <372036.patch.53ab149dc75c@nixpkgs.nixlore.dev>
In-Reply-To: <372036@nixpkgs.nixlore.dev>
References: <372036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372036/commits/53ab149dc75c368282804d3bd99385ad29c78a17
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rp/rpcs3/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/rp/rpcs3/package.nix b/pkgs/by-name/rp/rpcs3/package.nix
index 07b0de1f7933..779d9048ca0e 100644
--- a/pkgs/by-name/rp/rpcs3/package.nix
+++ b/pkgs/by-name/rp/rpcs3/package.nix
@@ -34,10 +34,10 @@
 
 let
   # Keep these separate so the update script can regex them
-  rpcs3GitVersion = "17265-418a99a62";
-  rpcs3Version = "0.0.34-17265-418a99a62";
-  rpcs3Revision = "418a99a62b814b7f831072610c9e7d7b5e90610c";
-  rpcs3Hash = "sha256-NN7gEtt/18JCAHFZNQ8OqpATWx50qXda2Kk7NVq5T9Y=";
+  rpcs3GitVersion = "17323-92d070729";
+  rpcs3Version = "0.0.34-17323-92d070729";
+  rpcs3Revision = "92d07072915b99917892dd7833c06eb44a09e234";
+  rpcs3Hash = "sha256-GH2sXw1AYdqwzxucXFhVS0nM0eRhC+XDHS6RTZY8pYY=";
 
   inherit (qt6Packages)
     qtbase
