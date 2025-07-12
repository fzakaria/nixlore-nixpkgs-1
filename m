From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zarf: 0.57.0 -> 0.61.2
Date: Sat, 12 Jul 2025 10:59:49 +0000
Message-ID: <424564.patch.4bedb591831e@nixpkgs.nixlore.dev>
In-Reply-To: <424564@nixpkgs.nixlore.dev>
References: <424564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424564/commits/4bedb591831e7f7587bacd7c9ec5f6cc50da5898
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/za/zarf/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/za/zarf/package.nix b/pkgs/by-name/za/zarf/package.nix
index c88cec9f3e7e..7e58b5b78f0e 100644
--- a/pkgs/by-name/za/zarf/package.nix
+++ b/pkgs/by-name/za/zarf/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule rec {
   pname = "zarf";
-  version = "0.57.0";
+  version = "0.61.2";
 
   src = fetchFromGitHub {
     owner = "zarf-dev";
     repo = "zarf";
     tag = "v${version}";
-    hash = "sha256-KcBF3Iw3hiQ25UHaCCvsU5HOYWVE2b5RpeyprZ8omAA=";
+    hash = "sha256-UfBFcnwP1xnEyLw1aiSb6ax9YDpO/DZTpaydTdA8YpM=";
   };
 
-  vendorHash = "sha256-SgXOBLw2vtVsgLIcoYQTz1npQwzj99X/GnnqqSsmb10=";
+  vendorHash = "sha256-sr5Z0f8+mQc7paGzvksLYO4fKwEWCLOrrQFEwG2ddZI=";
   proxyVendor = true;
 
   nativeBuildInputs = [ installShellFiles ];
