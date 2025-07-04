From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mobroute: 0.9.0 -> 0.10.0
Date: Fri, 04 Jul 2025 00:49:35 +0000
Message-ID: <422251.patch.6dbadc6a2a1b@nixpkgs.nixlore.dev>
In-Reply-To: <422251@nixpkgs.nixlore.dev>
References: <422251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422251/commits/6dbadc6a2a1b9e75ca660c8f7b171a0cdd0cc8e0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mobroute/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/mobroute/package.nix b/pkgs/by-name/mo/mobroute/package.nix
index 6f1006ca9fdb..74fe7659aee0 100644
--- a/pkgs/by-name/mo/mobroute/package.nix
+++ b/pkgs/by-name/mo/mobroute/package.nix
@@ -8,15 +8,15 @@
 
 buildGoModule rec {
   pname = "mobroute";
-  version = "0.9.0";
+  version = "0.10.0";
 
   src = fetchFromSourcehut {
     owner = "~mil";
     repo = "mobroute";
     rev = "v${version}";
-    hash = "sha256-eMLn9Px6jO88CQWpwFF7JK1UPHoEbhDXoU2G1aYe2dw=";
+    hash = "sha256-qQmOvo8fVZfAE0XzX1YPhfzXrBXEWwRkNNnhLQFd4ec=";
   };
-  vendorHash = "sha256-fMIa9HCfK6YDb0V0RhzomwuSqPhlwLBHJRjQV96cY8g=";
+  vendorHash = "sha256-HcHPQq9KmqSB5RdmZDFR6BXsVoJ4XfBMClS8hR8weCU=";
 
   buildInputs = [ sqlite ];
   tags = [
