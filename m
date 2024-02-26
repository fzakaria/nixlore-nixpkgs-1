From: "Loutr_" <l.ta-ma@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] chore: remove redundant mdDoc calls
Date: Mon, 26 Feb 2024 22:24:08 +0000
Message-ID: <291684.patch.f4ec4b1918ea@nixpkgs.nixlore.dev>
In-Reply-To: <291684@nixpkgs.nixlore.dev>
References: <291684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291684/commits/f4ec4b1918ea1b02f925829239cf56bf5b7fb7d9
X-GitHub-Login: ltmaujean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/slskd.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-apps/slskd.nix b/nixos/modules/services/web-apps/slskd.nix
index a3ebc3c9d1b3..333c8ca34d62 100644
--- a/nixos/modules/services/web-apps/slskd.nix
+++ b/nixos/modules/services/web-apps/slskd.nix
@@ -22,7 +22,7 @@ in {
     };
 
     nginx = mkOption {
-      description = mdDoc "options for nginx";
+      description = "options for nginx";
       example = {
         enable = true;
         domain = "example.com";
@@ -39,7 +39,7 @@ in {
           contextPath = mkOption {
             type = path;
             default = "/";
-            description = mdDoc ''
+            description = ''
               The context path, i.e., the last part of the slskd
               URL. Typically '/' or '/slskd'. Default '/'
             '';
@@ -48,7 +48,7 @@ in {
             type = str;
             default = "localhost";
             example = "10.0.0.1";
-            description = mdDoc ''
+            description = ''
               The address at which slskd serves its web interface.
             '';
           };
