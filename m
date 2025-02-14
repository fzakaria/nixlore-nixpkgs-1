From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amazon-ecr-credential-helper: 0.9.0 -> 0.9.1
Date: Fri, 14 Feb 2025 02:11:32 +0000
Message-ID: <381921.patch.00b57c528c4e@nixpkgs.nixlore.dev>
In-Reply-To: <381921@nixpkgs.nixlore.dev>
References: <381921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381921/commits/00b57c528c4e8e17cd06c2e4270c84811ea118d5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amazon-ecr-credential-helper/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/am/amazon-ecr-credential-helper/package.nix b/pkgs/by-name/am/amazon-ecr-credential-helper/package.nix
index bc6be8d706eb..978b8cbb1c69 100644
--- a/pkgs/by-name/am/amazon-ecr-credential-helper/package.nix
+++ b/pkgs/by-name/am/amazon-ecr-credential-helper/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule rec {
   pname = "amazon-ecr-credential-helper";
-  version = "0.9.0";
+  version = "0.9.1";
 
   src = fetchFromGitHub {
     owner = "awslabs";
     repo = "amazon-ecr-credential-helper";
     rev = "v${version}";
-    sha256 = "sha256-TRYBZiddnN6wCErSLKCr9JEH/Ldxg+Oh2hA63+EwRjo=";
+    sha256 = "sha256-kX1I8HsOJKFogqpfTgFBedM6BObdkpYfYwx3tS2IdMo=";
   };
 
   vendorHash = null;
