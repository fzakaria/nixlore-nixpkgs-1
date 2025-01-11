From: "Mephist0phel3s" <alaskandrifter49@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] stuff
Date: Sat, 11 Jan 2025 17:31:50 +0000
Message-ID: <372991.patch.252bcaa9f216@nixpkgs.nixlore.dev>
In-Reply-To: <372991@nixpkgs.nixlore.dev>
References: <372991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372991/commits/252bcaa9f2162af0bbb1417118ac349529ea0160
X-GitHub-Login: Mephist0phel3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 27b2b28fe4b2..3f0541455da9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -327,7 +327,7 @@ with pkgs;
 
   djhtml = python3Packages.callPackage ../development/tools/djhtml { };
 
-  devil-diffusion = callPackage ../development/tools/devil-diffusion/devil-diffusion.nix { };
+  devil-diffusion = callPackage ../development/tools/devil-diffusion { };
 
   dnf-plugins-core = with python3Packages; toPythonApplication dnf-plugins-core;
 
