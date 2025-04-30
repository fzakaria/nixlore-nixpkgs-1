From: "misilelab" <misileminecord@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wakapi: 2.13.3 -> 2.13.4
Date: Wed, 30 Apr 2025 15:20:59 +0000
Message-ID: <403086.patch.135b7895da40@nixpkgs.nixlore.dev>
In-Reply-To: <403086@nixpkgs.nixlore.dev>
References: <403086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403086/commits/135b7895da4007c708d4b3b3a6d1c8c80e34d306
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/muety/wakapi/releases/tag/2.13.4

Signed-off-by: misilelab <misileminecord@gmail.com>
---
 pkgs/by-name/wa/wakapi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wa/wakapi/package.nix b/pkgs/by-name/wa/wakapi/package.nix
index 6e9421717852..0936daefb33d 100644
--- a/pkgs/by-name/wa/wakapi/package.nix
+++ b/pkgs/by-name/wa/wakapi/package.nix
@@ -6,7 +6,7 @@
   nix-update-script,
 }:
 let
-  version = "2.13.3";
+  version = "2.13.4";
 in
 buildGoModule {
   pname = "wakapi";
@@ -16,7 +16,7 @@ buildGoModule {
     owner = "muety";
     repo = "wakapi";
     tag = version;
-    hash = "sha256-J+h0FNVXkSHZr7Hb/q5T5TF0CVRd7e+iJg5b/oGPmsw=";
+    hash = "sha256-r4bk82+c2f2VZ8ObpeoIbIClJRhPPb5OyollMq3iS4I=";
   };
 
   vendorHash = "sha256-8SjBRagqdzJvW8eCKLeHBOQL4qX83USMIDDyS+8Mpvo=";
