From: "P." <d.ol.rod@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whalebird: removed electron version pin
Date: Thu, 13 Jun 2024 14:33:50 +0000
Message-ID: <319575.patch.139abc7ef60c@nixpkgs.nixlore.dev>
In-Reply-To: <319575@nixpkgs.nixlore.dev>
References: <319575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319575/commits/139abc7ef60c42c861647ddb98653d4c7b5314d0
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 34e81a12718f..b839ef42ae1e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -35558,9 +35558,7 @@ with pkgs;
 
   wgnord = callPackage ../applications/networking/wgnord/default.nix { };
 
-  whalebird = callPackage ../applications/misc/whalebird {
-    electron = electron_27;
-  };
+  whalebird = callPackage ../applications/misc/whalebird { };
 
   windowlab = callPackage ../applications/window-managers/windowlab { };
 
