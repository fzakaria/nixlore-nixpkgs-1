From: "Robert Medeiros" <robert@crimeminister.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] wip
Date: Thu, 27 Jun 2024 23:07:02 +0000
Message-ID: <323033.patch.6113f6067336@nixpkgs.nixlore.dev>
In-Reply-To: <323033@nixpkgs.nixlore.dev>
References: <323033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323033/commits/6113f60673363fd93a171a1ef140626e09a4657e
X-GitHub-Login: crimeminister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/network-filesystems/iroh.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/network-filesystems/iroh.nix b/nixos/modules/services/network-filesystems/iroh.nix
index 9005231eb587..7f93bba2d382 100644
--- a/nixos/modules/services/network-filesystems/iroh.nix
+++ b/nixos/modules/services/network-filesystems/iroh.nix
@@ -215,6 +215,8 @@ in
       }
     ];
 
+    environment.systemPackages = [ cfg.package ];
+
     # TODO If we need to have a static user/group, look here:
     # https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/misc/ids.nix
 
