From: "ern775" <eren.demir2479090@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] removed gtk3 package
Date: Wed, 09 Jul 2025 10:40:02 +0000
Message-ID: <423745.patch.badfc494a981@nixpkgs.nixlore.dev>
In-Reply-To: <423745@nixpkgs.nixlore.dev>
References: <423745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423745/commits/badfc494a981fc4e65fdbb385780c01bd27429ee
X-GitHub-Login: ern775
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/omenrgb.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/nixos/modules/hardware/omenrgb.nix b/nixos/modules/hardware/omenrgb.nix
index d723bbc66787..fc0dc073e036 100644
--- a/nixos/modules/hardware/omenrgb.nix
+++ b/nixos/modules/hardware/omenrgb.nix
@@ -22,10 +22,7 @@ in
 
     services.udev.packages = [ cfg.package ];
 
-    environment.systemPackages = [
-      cfg.package
-      pkgs.gtk3
-    ];
+    environment.systemPackages = [ cfg.package ];
 
   };
 
