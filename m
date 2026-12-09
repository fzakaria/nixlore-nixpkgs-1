From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/35] nixos/cosmic: add cosmic-theme-bundles
Date: Wed, 09 Dec 2026 11:20:55 +0000
Message-ID: <599787.patch.0c16c3b2ce43@nixpkgs.nixlore.dev>
In-Reply-To: <599787@nixpkgs.nixlore.dev>
References: <599787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599787/commits/0c16c3b2ce435fc03aea6ec001ba5d6e0f69169f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also link /share/icons as cosmic-theme-bundles has some icons

(cherry picked from commit 52368505697553f4fee0722f9055681561eff6b1)
---
 nixos/modules/services/desktop-managers/cosmic.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/desktop-managers/cosmic.nix b/nixos/modules/services/desktop-managers/cosmic.nix
index 6367414da6c9..e44724dcb067 100644
--- a/nixos/modules/services/desktop-managers/cosmic.nix
+++ b/nixos/modules/services/desktop-managers/cosmic.nix
@@ -78,6 +78,7 @@ in
       "/share/cosmic"
       "/share/cosmic-layouts"
       "/share/cosmic-themes"
+      "/share/icons"
     ];
     environment.systemPackages = utils.removePackagesByName (
       corePkgs
@@ -94,6 +95,7 @@ in
           cosmic-reader
           cosmic-screenshot
           cosmic-term
+          cosmic-theme-bundles
           cosmic-viewer
           cosmic-wallpapers
           cosmic-sound-theme
