From: "Mitchell Hanberg" <mitch@mitchellhanberg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sonarr: 4.0.14.2939 -> 4.0.15.2941
Date: Mon, 30 Jun 2025 18:35:05 +0000
Message-ID: <421312.patch.2eb69613cb7f@nixpkgs.nixlore.dev>
In-Reply-To: <421312@nixpkgs.nixlore.dev>
References: <421312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421312/commits/2eb69613cb7f7cd581b2c163180b4d28f693986a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e9deb974dc8fdec543e1267942dbb36690432eac)
---
 pkgs/by-name/so/sonarr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/so/sonarr/package.nix b/pkgs/by-name/so/sonarr/package.nix
index ae45fb817bff..dbb67d410bca 100644
--- a/pkgs/by-name/so/sonarr/package.nix
+++ b/pkgs/by-name/so/sonarr/package.nix
@@ -21,7 +21,7 @@
   applyPatches,
 }:
 let
-  version = "4.0.14.2939";
+  version = "4.0.15.2941";
   # The dotnet8 compatibility patches also change `yarn.lock`, so we must pass
   # the already patched lockfile to `fetchYarnDeps`.
   src = applyPatches {
@@ -29,7 +29,7 @@ let
       owner = "Sonarr";
       repo = "Sonarr";
       tag = "v${version}";
-      hash = "sha256-gtEDrAosI0Kyk712Kf8QDuloUBq9AArKdukX/PKAo8M=";
+      hash = "sha256-1lBUkodBDFpJD7pyHAFb8HRLrbK8wyAboX0A2oBQnTM=";
     };
     patches =
       [
