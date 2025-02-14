From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reader: 0.4.6 -> 0.4.7
Date: Fri, 14 Feb 2025 03:56:22 +0000
Message-ID: <381945.patch.e82c85c3c826@nixpkgs.nixlore.dev>
In-Reply-To: <381945@nixpkgs.nixlore.dev>
References: <381945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381945/commits/e82c85c3c826a6105e14aa14bb0679c9fc87f8e4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reader/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/reader/package.nix b/pkgs/by-name/re/reader/package.nix
index 522b0b07d2f5..30a4c7e0b1f3 100644
--- a/pkgs/by-name/re/reader/package.nix
+++ b/pkgs/by-name/re/reader/package.nix
@@ -6,16 +6,16 @@
 let
   self = buildGoModule {
     pname = "reader";
-    version = "0.4.6";
+    version = "0.4.7";
 
     src = fetchFromGitHub {
       owner = "mrusme";
       repo = "reader";
       tag = "v${self.version}";
-      hash = "sha256-Z0mDRL02wZfmPRVDTDV85MqI5Ztctqen7PmOSW5Ee48=";
+      hash = "sha256-Xg6ndfxKOfiIz654HcnhdvBGydOSSODBp8LnYxmqb4o=";
     };
 
-    vendorHash = "sha256-6k6Zmwdpc4rBsahtU9nJmTUqfDZi6EeaJGVeLFzbY34=";
+    vendorHash = "sha256-dr/y4BBBe5K9U24ikLzYA+B2mzTGpFuFqoj5OLXtUG4=";
 
     meta = {
       description = "Lightweight tool offering better readability of web pages on the CLI";
