From: "Ilya Epifanov" <mail@ilya.network>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] inav-configurator -> inav-configurator5
Date: Sat, 15 Jun 2024 13:24:00 +0000
Message-ID: <320054.patch.2d9209295b5f@nixpkgs.nixlore.dev>
In-Reply-To: <320054@nixpkgs.nixlore.dev>
References: <320054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320054/commits/2d9209295b5f99ca45dbc95cef5a179f46ef89fe
X-GitHub-Login: ilya-epifanov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2411.section.md | 2 ++
 pkgs/top-level/all-packages.nix                   | 2 +-
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index 209655cc9925..e056c299713e 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -223,6 +223,8 @@
 
 ## Backward Incompatibilities {#sec-release-24.11-incompatibilities}
 
+- `inav-configurator` package was renamed into `inav-configurator5`. Please use an appropriate version matching your firmware.
+
 - Nixpkgs now requires Nix 2.3.17 or newer to allow for zstd compressed binary artifacts.
 
 - The `sound` options have been removed or renamed, as they had a lot of unintended side effects. See [below](#sec-release-24.11-migration-sound) for details.
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cd8de9e91d8c..757f2b894f11 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17877,7 +17877,7 @@ with pkgs;
 
   apmplanner2 = libsForQt5.callPackage ../applications/science/robotics/apmplanner2 { };
 
-  inav-configurator = callPackage ../by-name/in/inav-configurator/package.nix {
+  inav-configurator5 = callPackage ../by-name/in/inav-configurator/package.nix {
     version = "5.1.0";
     hash = "sha256-ZvZxQICa5fnJBTx0aW/hqQCuhQW9MkcVa2sOjPYaPXM=";
     packed = true;
