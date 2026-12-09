From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/35] cosmic-player: 1.11.0 -> 1.12.0
Date: Wed, 09 Dec 2026 11:20:38 +0000
Message-ID: <599787.patch.2e904997c906@nixpkgs.nixlore.dev>
In-Reply-To: <599787@nixpkgs.nixlore.dev>
References: <599787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599787/commits/2e904997c906f7cedb29372796417614f457981d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209112038.IObK8iN8CyZefF0J4h4RsUdkCTmoROZLmwkYs09LiAg@z>

Diff: https://github.com/pop-os/cosmic-player/compare/epoch-1.11.0...epoch-1.12.0
(cherry picked from commit 56e3d60cc370d8a9445c8c4d18467716bb3fddd8)
---
 pkgs/by-name/co/cosmic-player/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-player/package.nix b/pkgs/by-name/co/cosmic-player/package.nix
index 7cb14e90b067..921dfcc6613f 100644
--- a/pkgs/by-name/co/cosmic-player/package.nix
+++ b/pkgs/by-name/co/cosmic-player/package.nix
@@ -22,17 +22,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cosmic-player";
-  version = "1.11.0";
+  version = "1.12.0";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitHub {
     owner = "pop-os";
     repo = "cosmic-player";
     tag = "epoch-${finalAttrs.version}";
-    hash = "sha256-EZPxvdVo7KmkT3mG/L+4V3ohOKKMrWM1wywbO6nGWx4=";
+    hash = "sha256-q3PD2olWNxhhYmPH80JMKq9QNuayPWj+9Z0S5hQTq/U=";
   };
 
-  cargoHash = "sha256-Px+J8he6YMvWIpCBngnPVgId2nfA1Ed5v4cxZUJa10Q=";
+  cargoHash = "sha256-vVp+bSHcdTqmvPDDM1/Zt5UEGsnWz+DrNBimLK/Jpnw=";
 
   separateDebugInfo = true;
   __structuredAttrs = true;
