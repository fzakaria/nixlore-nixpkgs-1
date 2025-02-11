From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nginxMainline: 1.27.3 -> 1.27.4
Date: Tue, 11 Feb 2025 02:16:04 +0000
Message-ID: <381039.patch.b6853a65dc8b@nixpkgs.nixlore.dev>
In-Reply-To: <381039@nixpkgs.nixlore.dev>
References: <381039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381039/commits/b6853a65dc8bcd3f5d3718a42308271d8dcd0927
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to https://www.openwall.com/lists/oss-security/2025/02/05/8.

Fix CVE-2025-23419.

Change-Id: Iaac69b5071f02f608cb895338f42f15f7ac25831
Signed-off-by: Raito Bezarius <masterancpp@gmail.com>
(cherry picked from commit ce39f53682acc2f2553bb5d2d2efbc8c9488b83e)
---
 pkgs/servers/http/nginx/mainline.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/nginx/mainline.nix b/pkgs/servers/http/nginx/mainline.nix
index cd314ea48f8f..0060f6de1791 100644
--- a/pkgs/servers/http/nginx/mainline.nix
+++ b/pkgs/servers/http/nginx/mainline.nix
@@ -1,6 +1,6 @@
 { callPackage, ... }@args:
 
 callPackage ./generic.nix args {
-  version = "1.27.3";
-  hash = "sha256-uiOpVo9EIDa2HNDim9ZqR7kGNO+pHgss8tcZBXqbeQM=";
+  version = "1.27.4";
+  hash = "sha256-KUgW+HmzAOYh+k7dU1PdHsALrbBWOZ7Osw3n22S3U7I=";
 }
