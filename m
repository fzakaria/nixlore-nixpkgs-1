From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kops: 1.33.0 -> 1.35.0
Date: Sun, 20 Oct 2024 06:56:09 +0000
Message-ID: <349947.patch.ccabe1bc86b0@nixpkgs.nixlore.dev>
In-Reply-To: <349947@nixpkgs.nixlore.dev>
References: <349947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349947/commits/ccabe1bc86b05f409cbf10e0e27b68a72f53b5b9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/kops/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/cluster/kops/default.nix b/pkgs/applications/networking/cluster/kops/default.nix
index 2e08c978fd39..f19a3895793d 100644
--- a/pkgs/applications/networking/cluster/kops/default.nix
+++ b/pkgs/applications/networking/cluster/kops/default.nix
@@ -83,8 +83,8 @@ rec {
   };
 
   kops_1_33 = mkKops rec {
-    version = "1.33.0";
-    sha256 = "sha256-VnnKWcU83yqsKW54Q1tr99/Ln8ppMyB7GLl70rUFGDY=";
+    version = "1.35.0";
+    sha256 = "sha256-ASnKoe7HiXPJXvXMJg4unB6+prpAgIjPwFBtsh91Zfc=";
     rev = "v${version}";
   };
 }
