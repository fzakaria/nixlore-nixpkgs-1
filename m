From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/g810-led: add to modules-list.nix
Date: Fri, 15 Nov 2024 19:10:36 +0000
Message-ID: <356252.patch.8e97f2b0aed6@nixpkgs.nixlore.dev>
In-Reply-To: <356252@nixpkgs.nixlore.dev>
References: <356252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356252/commits/8e97f2b0aed6298094c2e6d5dfe3bd7a5e824f64
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 059a8da6b10b5d301a9b0c100d699f197800ac8b)
---
 nixos/modules/module-list.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index dbf82d63d5e5..5f5a611f7a88 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -589,6 +589,7 @@
   ./services/hardware/fancontrol.nix
   ./services/hardware/freefall.nix
   ./services/hardware/fwupd.nix
+  ./services/hardware/g810-led.nix
   ./services/hardware/handheld-daemon.nix
   ./services/hardware/hddfancontrol.nix
   ./services/hardware/illum.nix
