From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixosModules.readOnlyPkgs: Add roberth to meta.maintainers
Date: Fri, 20 Sep 2024 11:20:25 +0000
Message-ID: <343243.patch.400c4099a3a5@nixpkgs.nixlore.dev>
In-Reply-To: <343243@nixpkgs.nixlore.dev>
References: <343243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343243/commits/400c4099a3a56ed6dc249dc98ad21c593655ad8e
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... and add to CODEOWNERS
---
 .github/CODEOWNERS                       | 1 +
 nixos/modules/misc/nixpkgs/read-only.nix | 3 +++
 2 files changed, 4 insertions(+)

diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
index 586ff0ce7727..ee0d0a464181 100644
--- a/.github/CODEOWNERS
+++ b/.github/CODEOWNERS
@@ -100,6 +100,7 @@ nixos/modules/installer/tools/nix-fallback-paths.nix  @NixOS/nix-team @raitobeza
 /nixos/lib/eval-config.nix                            @infinisil
 /nixos/modules/system/activation/bootspec.nix         @grahamc @cole-h @raitobezarius
 /nixos/modules/system/activation/bootspec.cue         @grahamc @cole-h @raitobezarius
+/nixos/modules/misc/nixpkgs/read-only.nix             @roberth
 
 # NixOS integration test driver
 /nixos/lib/test-driver  @tfc
diff --git a/nixos/modules/misc/nixpkgs/read-only.nix b/nixos/modules/misc/nixpkgs/read-only.nix
index e3c4525e7db3..534c56d211b7 100644
--- a/nixos/modules/misc/nixpkgs/read-only.nix
+++ b/nixos/modules/misc/nixpkgs/read-only.nix
@@ -71,4 +71,7 @@ in
     nixpkgs.hostPlatform = cfg.pkgs.stdenv.hostPlatform;
     nixpkgs.buildPlatform = cfg.pkgs.stdenv.buildPlatform;
   };
+  meta.maintainers = [
+    lib.maintainers.roberth
+  ];
 }
