From: "Spencer Heywood" <github@heywoodlh.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beeper-bridge-manager: fix styling and typo
Date: Wed, 11 Sep 2024 20:25:24 +0000
Message-ID: <341242.patch.dd32ffd55c62@nixpkgs.nixlore.dev>
In-Reply-To: <341242@nixpkgs.nixlore.dev>
References: <341242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341242/commits/dd32ffd55c629def8bb4d013b4f3779d0418fcd1
X-GitHub-Login: heywoodlh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beeper-bridge-manager/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/be/beeper-bridge-manager/package.nix b/pkgs/by-name/be/beeper-bridge-manager/package.nix
index d138e5de0e2e..3beaa9cfc512 100644
--- a/pkgs/by-name/be/beeper-bridge-manager/package.nix
+++ b/pkgs/by-name/be/beeper-bridge-manager/package.nix
@@ -17,11 +17,11 @@ buildGoModule rec {
   vendorHash = "sha256-uz4pao8Y/Sb3fffi9d0lbWQEUMohbthA6t6k6PfQz2M=";
 
   meta = {
-    description = "Tool for running self-hosted bridges with the Beeper Matrix server. ";
+    description = "Tool for running self-hosted bridges with the Beeper Matrix server.";
     homepage = "https://github.com/beeper/bridge-manager";
     license = lib.licenses.asl20;
     maintainers = [ lib.maintainers.heywoodlh ];
     mainProgram = "bbctl";
-    changelog = "https://github.com/beeper/bridge-manager/releases/tag/v{version}";
+    changelog = "https://github.com/beeper/bridge-manager/releases/tag/v${version}";
   };
 }
