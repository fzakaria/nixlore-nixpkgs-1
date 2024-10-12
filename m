From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jake: 10.8.7 -> 10.9.1
Date: Sat, 12 Oct 2024 15:52:00 +0000
Message-ID: <348107.patch.1ea6d6b6a342@nixpkgs.nixlore.dev>
In-Reply-To: <348107@nixpkgs.nixlore.dev>
References: <348107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348107/commits/1ea6d6b6a34276f1685b83a19e31fca7d732eeb4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/jake/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/jake/default.nix b/pkgs/development/tools/jake/default.nix
index b91a779cb53c..68e72cf984c6 100644
--- a/pkgs/development/tools/jake/default.nix
+++ b/pkgs/development/tools/jake/default.nix
@@ -5,16 +5,16 @@
 
 buildNpmPackage rec {
   pname = "jake";
-  version = "10.8.7";
+  version = "10.9.1";
 
   src = fetchFromGitHub {
     owner = "jakejs";
     repo = "jake";
     rev = "v${version}";
-    hash = "sha256-Qado9huQx9MVTFp8t7szB+IUVNWQqT/ni62JnURQqeM=";
+    hash = "sha256-rYWr/ACr14/WE88Gk6Kpyl2pq1XRHSfZGXHrwbGC8hQ=";
   };
 
-  npmDepsHash = "sha256-3pOFrH/em/HMTswrZLAeqPAb9U0/odcZPt4AkQkMhZM=";
+  npmDepsHash = "sha256-BwOfPRiVMpFo9tG9oY2r82w2g3y/7sL3PD5epd2igmI=";
 
   dontNpmBuild = true;
 
