From: "Adam Dinwoodie" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nix-remote-build: correct comment
Date: Fri, 20 Dec 2024 10:52:12 +0000
Message-ID: <366770.patch.0497335872b6@nixpkgs.nixlore.dev>
In-Reply-To: <366770@nixpkgs.nixlore.dev>
References: <366770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366770/commits/0497335872b6f1be574de4287d9db72a46cff2da
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This module potentially generates `/etc/nix/machines`. Correct an existing comment to refer to that path rather than `/etc/machines`.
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
