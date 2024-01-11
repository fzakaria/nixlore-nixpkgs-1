From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] opentofu: 1.6.0-beta5 -> 1.6.0-rc1
Date: Thu, 11 Jan 2024 15:38:16 +0000
Message-ID: <280302.patch.21f8a70e6e7e@nixpkgs.nixlore.dev>
In-Reply-To: <280302@nixpkgs.nixlore.dev>
References: <280302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280302/commits/21f8a70e6e7e89c1f81b4a0d6afa5fd411268997
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/opentofu/opentofu/compare/v1.6.0-beta5...v1.6.0-rc1

Changelog: https://github.com/opentofu/opentofu/blob/v1.6.0-rc1/CHANGELOG.md
(cherry picked from commit e34f3ea768747085a60a4a9466af5e3f5f16df47)
---
 pkgs/applications/networking/cluster/opentofu/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/cluster/opentofu/default.nix b/pkgs/applications/networking/cluster/opentofu/default.nix
index 7f9af3caac57..206cbc6463d8 100644
--- a/pkgs/applications/networking/cluster/opentofu/default.nix
+++ b/pkgs/applications/networking/cluster/opentofu/default.nix
@@ -14,13 +14,13 @@
 let
   package =  buildGoModule rec {
     pname = "opentofu";
-    version = "1.6.0-beta5";
+    version = "1.6.0-rc1";
 
     src = fetchFromGitHub {
       owner = "opentofu";
       repo = "opentofu";
       rev = "v${version}";
-      hash = "sha256-RHAhftoqGs9ZoO+NGvZ0AAvT5UWRKzV7cHX1/qVCAMU=";
+      hash = "sha256-3aNK0i0LrFmDT6JEvlYggIPC+DsilUtkrcp8E0w8FO8=";
     };
     vendorHash = "sha256-kSm5RZqQRgbmPaKt5IWmuMhHwAu+oJKTX1q1lbE7hWk=";
     ldflags = [ "-s" "-w" "-X" "github.com/opentofu/opentofu/version.dev=no" ];
