From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] pantheon.elementary-dock: 8.1.1 -> 8.1.2
Date: Fri, 13 Jun 2025 15:18:47 +0000
Message-ID: <416478.patch.f8c7d7b94286@nixpkgs.nixlore.dev>
In-Reply-To: <416478@nixpkgs.nixlore.dev>
References: <416478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416478/commits/f8c7d7b9428699e8aa6039485fc4f184d5b64127
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/elementary/dock/compare/8.1.1...8.1.2
---
 pkgs/desktops/pantheon/apps/elementary-dock/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/pantheon/apps/elementary-dock/default.nix b/pkgs/desktops/pantheon/apps/elementary-dock/default.nix
index 40cae8d9d62e..a5daf2a75a4d 100644
--- a/pkgs/desktops/pantheon/apps/elementary-dock/default.nix
+++ b/pkgs/desktops/pantheon/apps/elementary-dock/default.nix
@@ -18,7 +18,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "elementary-dock";
-  version = "8.1.1";
+  version = "8.1.2";
 
   outputs = [
     "out"
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "elementary";
     repo = "dock";
     rev = finalAttrs.version;
-    hash = "sha256-Z6Y/UR6B4tygmetfZq5sOyn5nfq8+CmuR3NpegzCyo8=";
+    hash = "sha256-hZ1xfEBN+pGj0TxNy5dSQrYuba2I0dmXl0p65rU73H4=";
   };
 
   depsBuildBuild = [ pkg-config ];
