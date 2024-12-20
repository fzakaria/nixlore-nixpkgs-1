From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nix-remote-build: correct comment
Date: Fri, 20 Dec 2024 14:02:37 +0000
Message-ID: <366831.patch.3a830d4e258a@nixpkgs.nixlore.dev>
In-Reply-To: <366831@nixpkgs.nixlore.dev>
References: <366831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366831/commits/3a830d4e258a8116b75238c42dbf6b3eaff83ac8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This module potentially generates `/etc/nix/machines`. Correct an
existing comment to refer to that path rather than `/etc/machines`.

(cherry picked from commit 3275a6b3613c387d99cf2978a4a68a8af69bed11)
---
 nixos/modules/config/nix-remote-build.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/config/nix-remote-build.nix b/nixos/modules/config/nix-remote-build.nix
index 11fcec30ff64..4786fef31d06 100644
--- a/nixos/modules/config/nix-remote-build.nix
+++ b/nixos/modules/config/nix-remote-build.nix
@@ -225,7 +225,7 @@ in
     };
   };
 
-  # distributedBuilds does *not* inhibit /etc/machines generation; caller may
+  # distributedBuilds does *not* inhibit /etc/nix/machines generation; caller may
   # override that nix option.
   config = mkIf cfg.enable {
     assertions =
