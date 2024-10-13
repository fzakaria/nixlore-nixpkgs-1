From: "ChristianBingman" <christianbingman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] Fix missing ;
Date: Sun, 13 Oct 2024 16:16:58 +0000
Message-ID: <348301.patch.cab374afe27b@nixpkgs.nixlore.dev>
In-Reply-To: <348301@nixpkgs.nixlore.dev>
References: <348301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348301/commits/cab374afe27b9c5beb5fceac74ee88d3b3577cb9
X-GitHub-Login: ChristianBingman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/usbipd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/hardware/usbipd.nix b/nixos/modules/services/hardware/usbipd.nix
index 5244a43bb457..3a727b5875d3 100755
--- a/nixos/modules/services/hardware/usbipd.nix
+++ b/nixos/modules/services/hardware/usbipd.nix
@@ -96,5 +96,5 @@ in
       };
   };
   meta.maintainers = with maintainers; [ cbingman ];
-  meta.buildDocsInSandbox = false
+  meta.buildDocsInSandbox = false;
 }
