From: "Lillian-Violet" <git@gladtherescake.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] Made a small format error doing it manually
Date: Fri, 24 Nov 2023 13:14:49 +0000
Message-ID: <269635.patch.198a3b3acf3a@nixpkgs.nixlore.dev>
In-Reply-To: <269635@nixpkgs.nixlore.dev>
References: <269635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269635/commits/198a3b3acf3a88f138b7064e717031f0acfb50e7
X-GitHub-Login: Lillian-Violet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/azuredatastudio/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/azuredatastudio/default.nix b/pkgs/applications/misc/azuredatastudio/default.nix
index 74f2f4587c09..0fee1fd06d2c 100644
--- a/pkgs/applications/misc/azuredatastudio/default.nix
+++ b/pkgs/applications/misc/azuredatastudio/default.nix
@@ -1,6 +1,4 @@
-{
-  stdenv
-  
+{ stdenv
 , lib
 , fetchurl
 , copyDesktopItems
