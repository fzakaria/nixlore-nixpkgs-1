From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/26] unlink a non-option to fix manual build
Date: Wed, 26 Feb 2025 01:38:12 +0000
Message-ID: <385143.patch.f4256945fbb6@nixpkgs.nixlore.dev>
In-Reply-To: <385143@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143/commits/f4256945fbb6de7343b689a7a5ea2ed54cb82de8
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/auto-upgrade.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
index a74725468724..66f9daa229b5 100644
--- a/nixos/modules/tasks/auto-upgrade.nix
+++ b/nixos/modules/tasks/auto-upgrade.nix
@@ -283,10 +283,10 @@ in
 
           Using [`maxDesyncAge`](#opt-system.autoUpgrade.desync._name_.maxDesyncAge), you can
           limit the number of rebuilds that one nixpkgs version is allowed to span.
-          For example, if you have [`system.autoUpgrade`](#opt-system.autoUpgrade) set to
-          upgrade once a day, and [`maxDesyncAge`](#opt-system.autoUpgrade.desync._name_.maxDesyncAge)
-          set to `14` (the default), then your packages will always be on a version of `nixpkgs`
-          that is at most two weeks old.
+          For example, if you have `system.autoUpgrade` set to upgrade once a day, and
+          [`maxDesyncAge`](#opt-system.autoUpgrade.desync._name_.maxDesyncAge) set to `14`
+          (the default), then your packages will always be on a version of `nixpkgs` that is
+          at most two weeks old.
           If no such version has a passing build for two weeks, then the `mixos-rebuild`
           service will still fail.
 
