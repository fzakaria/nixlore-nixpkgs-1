From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] jellyfin: 10.9.10 -> 10.9.11
Date: Wed, 25 Sep 2024 10:38:13 +0000
Message-ID: <344410.patch.1dac89beed1b@nixpkgs.nixlore.dev>
In-Reply-To: <344410@nixpkgs.nixlore.dev>
References: <344410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344410/commits/1dac89beed1b41df7a78812ca321294721c8e42d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9e4ad8fa9bf7f56fa779db3c0ff894acf0f1d59f)
---
 pkgs/by-name/je/jellyfin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/je/jellyfin/package.nix b/pkgs/by-name/je/jellyfin/package.nix
index c62a917a7465..f607c5d98c5d 100644
--- a/pkgs/by-name/je/jellyfin/package.nix
+++ b/pkgs/by-name/je/jellyfin/package.nix
@@ -13,13 +13,13 @@
 
 buildDotnetModule rec {
   pname = "jellyfin";
-  version = "10.9.10"; # ensure that jellyfin-web has matching version
+  version = "10.9.11"; # ensure that jellyfin-web has matching version
 
   src = fetchFromGitHub {
     owner = "jellyfin";
     repo = "jellyfin";
     rev = "v${version}";
-    sha256 = "sha256-tkSQ7BKic/MD7xcvAPHeFb/RDz++KTLhmAzR4cv1q10=";
+    sha256 = "sha256-gZJIsNKXwhUUVgJh8vXuGSu9DEyrVY8NuIeyZHHQKN4=";
   };
 
   propagatedBuildInputs = [ sqlite ];
