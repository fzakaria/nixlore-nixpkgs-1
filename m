From: "Julio Tain Sueiras" <juliosueiras@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] Fix package option for sysbox module
Date: Sun, 10 Dec 2023 01:07:37 +0000
Message-ID: <273241.patch.932b96863304@nixpkgs.nixlore.dev>
In-Reply-To: <273241@nixpkgs.nixlore.dev>
References: <273241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273241/commits/932b968633047e3038fc1bbc20af10d4c15cda1a
X-GitHub-Login: juliosueiras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/sysbox.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/virtualisation/sysbox.nix b/nixos/modules/virtualisation/sysbox.nix
index 62dfc787d3b2..6634d1abf5da 100644
--- a/nixos/modules/virtualisation/sysbox.nix
+++ b/nixos/modules/virtualisation/sysbox.nix
@@ -18,8 +18,7 @@ in
           lib.mdDoc ''
             This option enables sysbox
           '';
-      };
-    };
+        };
 
     package = mkPackageOption pkgs "sysbox" { };
   };
