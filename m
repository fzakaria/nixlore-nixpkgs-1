From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] folder-color-switcher: 1.6.6 -> 1.6.7
Date: Sat, 11 Jan 2025 10:49:15 +0000
Message-ID: <372904.patch.477082593b87@nixpkgs.nixlore.dev>
In-Reply-To: <372904@nixpkgs.nixlore.dev>
References: <372904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372904/commits/477082593b87d1e9d8f1e1558732cd066a0343f9
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/linuxmint/folder-color-switcher/compare/208e66285ec33a078205a221af579c79bc8cad01...5bd94d3ffdb9585c09832f0beabb14f0e67e8d58
---
 pkgs/by-name/fo/folder-color-switcher/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fo/folder-color-switcher/package.nix b/pkgs/by-name/fo/folder-color-switcher/package.nix
index 288c6a15f80f..ed1668b08a95 100644
--- a/pkgs/by-name/fo/folder-color-switcher/package.nix
+++ b/pkgs/by-name/fo/folder-color-switcher/package.nix
@@ -8,14 +8,14 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "folder-color-switcher";
-  version = "1.6.6";
+  version = "1.6.7";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = pname;
     # They don't really do tags, this is just a named commit.
-    rev = "208e66285ec33a078205a221af579c79bc8cad01";
-    hash = "sha256-t38eEFgbrFsZ+vy+axIeL8j6todPLg4NqS6DM20iIxQ=";
+    rev = "5bd94d3ffdb9585c09832f0beabb14f0e67e8d58";
+    hash = "sha256-77+b7yVcTvBjtmXGOUIrh88IaxvCiBNM+hbZoN0+zoI=";
   };
 
   nativeBuildInputs = [
