From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/35] cosmic-idle: 1.11.0 -> 1.12.0
Date: Wed, 09 Dec 2026 11:20:30 +0000
Message-ID: <599787.patch.aef82e14c455@nixpkgs.nixlore.dev>
In-Reply-To: <599787@nixpkgs.nixlore.dev>
References: <599787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599787/commits/aef82e14c455018deac43c8c9190029094b74ee8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209112030.keVDlX5udFfPwH26VUU-Vjnwavw7Qa3p0hNDNECOVmo@z>

Diff: https://github.com/pop-os/cosmic-idle/compare/epoch-1.11.0...epoch-1.12.0
(cherry picked from commit f8beea654512219bbfb10d8d53931913fa05058c)
---
 pkgs/by-name/co/cosmic-idle/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-idle/package.nix b/pkgs/by-name/co/cosmic-idle/package.nix
index 3a3673e58f2d..b1d9939fdd9f 100644
--- a/pkgs/by-name/co/cosmic-idle/package.nix
+++ b/pkgs/by-name/co/cosmic-idle/package.nix
@@ -16,21 +16,21 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cosmic-idle";
-  version = "1.11.0";
+  version = "1.12.0";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitHub {
     owner = "pop-os";
     repo = "cosmic-idle";
     tag = "epoch-${finalAttrs.version}";
-    hash = "sha256-j1SkYPmePDs4M8aEuRSujCk5L56BT7KD53axn/0AFTI=";
+    hash = "sha256-aVPiZyuaruSPw9BGPg9I/UD9TZmHVpbWteE9ruYSvII=";
   };
 
   postPatch = ''
     substituteInPlace src/main.rs --replace-fail '"/bin/sh"' '"${lib.getExe' bash "sh"}"'
   '';
 
-  cargoHash = "sha256-jWTVQDwID/GkPTBL1SFDta/22j/7FM0uPK0/JVe3BvA=";
+  cargoHash = "sha256-zirY87+JRrOp1eSB4kw2s0+3bm7SY78xqL4PyVhp6Lo=";
 
   separateDebugInfo = true;
   __structuredAttrs = true;
