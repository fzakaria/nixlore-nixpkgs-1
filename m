From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reader: 0.4.7 -> 0.5.0
Date: Thu, 15 May 2025 19:09:16 +0000
Message-ID: <407432.patch.5f88fe4abcee@nixpkgs.nixlore.dev>
In-Reply-To: <407432@nixpkgs.nixlore.dev>
References: <407432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407432/commits/5f88fe4abcee37b87b00e99e2204de3b13e0db2a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reader/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/reader/package.nix b/pkgs/by-name/re/reader/package.nix
index 30a4c7e0b1f3..decd816d28a4 100644
--- a/pkgs/by-name/re/reader/package.nix
+++ b/pkgs/by-name/re/reader/package.nix
@@ -6,16 +6,16 @@
 let
   self = buildGoModule {
     pname = "reader";
-    version = "0.4.7";
+    version = "0.5.0";
 
     src = fetchFromGitHub {
       owner = "mrusme";
       repo = "reader";
       tag = "v${self.version}";
-      hash = "sha256-Xg6ndfxKOfiIz654HcnhdvBGydOSSODBp8LnYxmqb4o=";
+      hash = "sha256-qu48ikqm4EmoeL9j67tGkX3EFBd1JdrLWhhmoElCoJY=";
     };
 
-    vendorHash = "sha256-dr/y4BBBe5K9U24ikLzYA+B2mzTGpFuFqoj5OLXtUG4=";
+    vendorHash = "sha256-8IjN7hm5Rg9ItkxE9pbnkVr5t+tG95W9vvXyGaWmEIA=";
 
     meta = {
       description = "Lightweight tool offering better readability of web pages on the CLI";
