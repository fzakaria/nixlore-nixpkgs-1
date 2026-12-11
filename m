From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] katana: 1.8.0 -> 1.9.0
Date: Fri, 11 Dec 2026 12:45:13 +0000
Message-ID: <600778.patch.7b582c664ca8@nixpkgs.nixlore.dev>
In-Reply-To: <600778@nixpkgs.nixlore.dev>
References: <600778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600778/commits/7b582c664ca8cef8e9c53936ee0feec7c179f7c0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/katana/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ka/katana/package.nix b/pkgs/by-name/ka/katana/package.nix
index 9ecb2a57d6d7..93c3d8fdf04b 100644
--- a/pkgs/by-name/ka/katana/package.nix
+++ b/pkgs/by-name/ka/katana/package.nix
@@ -9,7 +9,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "katana";
-  version = "1.8.0";
+  version = "1.9.0";
 
   __structuredAttrs = true;
 
@@ -17,10 +17,10 @@ buildGoModule (finalAttrs: {
     owner = "projectdiscovery";
     repo = "katana";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XpFE4g5TuO7KqDwKjj8J7h/Nkngh1BGN1bwK8e/1RU0=";
+    hash = "sha256-WRMzoJoOx8q9QSKOwNBu202+iumc2i6SFFxfMlynA6g=";
   };
 
-  vendorHash = "sha256-+fq0QAu61U5plFL7I/qTD0NYGeOnK4WfLnpkY9MvNtE=";
+  vendorHash = "sha256-XN2/NB39I/c3XVNWflXjc3Klwh/ZcuxsXVow4wmVwkg=";
 
   subPackages = [ "cmd/katana" ];
 
