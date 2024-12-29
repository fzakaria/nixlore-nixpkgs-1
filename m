From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] snapcraft: disable broken test due to dependency difference in nixpkgs
Date: Sun, 29 Dec 2024 22:06:24 +0000
Message-ID: <369246.patch.ab4fe0490b0d@nixpkgs.nixlore.dev>
In-Reply-To: <369246@nixpkgs.nixlore.dev>
References: <369246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369246/commits/ab4fe0490b0dec8fb473e863329f0e50a7b8cf09
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snapcraft/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sn/snapcraft/package.nix b/pkgs/by-name/sn/snapcraft/package.nix
index 77c4aaf02432..c7927f854cdf 100644
--- a/pkgs/by-name/sn/snapcraft/package.nix
+++ b/pkgs/by-name/sn/snapcraft/package.nix
@@ -170,6 +170,7 @@ python3Packages.buildPythonApplication rec {
     "test_lifecycle_write_component_metadata"
     "test_parse_info_integrated"
     "test_patch_elf"
+    "test_project_platform_unknown_name"
     "test_remote_builder_init"
     "test_setup_assets_remote_icon"
     "test_snap_command_fallback"
