From: "Ilya Epifanov" <mail@ilya.network>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] betaflight-configurator: rename to betaflight-configurator10_10
Date: Sat, 11 May 2024 10:23:41 +0000
Message-ID: <310811.patch.e14fc4b6da97@nixpkgs.nixlore.dev>
In-Reply-To: <310811@nixpkgs.nixlore.dev>
References: <310811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310811/commits/e14fc4b6da9723617a51b5349283ac035e6f4ff5
X-GitHub-Login: ilya-epifanov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 584c7a8a3f07..a57b23368b7c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18299,7 +18299,7 @@ with pkgs;
 
   apmplanner2 = libsForQt5.callPackage ../applications/science/robotics/apmplanner2 { };
 
-  betaflight-configurator = callPackage ../by-name/be/betaflight-configurator/package.nix {
+  betaflight-configurator10_10 = callPackage ../by-name/be/betaflight-configurator/package.nix {
     version = "10.10.0";
     sha256 = "sha256-UB5Vr5wyCUZbOaQNckJQ1tAXwh8VSLNI1IgTiJzxV08";
   };
