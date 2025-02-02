From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] outline: 0.81.1 -> 0.82.0-0
Date: Sun, 02 Feb 2025 20:47:11 +0000
Message-ID: <378930.patch.29c65db535e2@nixpkgs.nixlore.dev>
In-Reply-To: <378930@nixpkgs.nixlore.dev>
References: <378930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378930/commits/29c65db535e2b0dd579949719b7bed48de819736
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/outline/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/web-apps/outline/default.nix b/pkgs/servers/web-apps/outline/default.nix
index f6cee4bd1c8a..a9d334235e13 100644
--- a/pkgs/servers/web-apps/outline/default.nix
+++ b/pkgs/servers/web-apps/outline/default.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation rec {
   pname = "outline";
-  version = "0.81.1";
+  version = "0.82.0-0";
 
   src = fetchFromGitHub {
     owner = "outline";
     repo = "outline";
     rev = "v${version}";
-    hash = "sha256-P0JDkuEm5eeVwi0+C7uSytA2NPQXUgJEDxqPiJfRNvs=";
+    hash = "sha256-1Qdppo6AWUkAi2eduq99JggdftSY6Z+SpG+E2rZvIPg=";
   };
 
   nativeBuildInputs = [
@@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
 
   yarnOfflineCache = fetchYarnDeps {
     yarnLock = "${src}/yarn.lock";
-    hash = "sha256-j0mA+2GQZNxQoEi8qwmipUXGjPL4/bY5GHAT0o92Ob0=";
+    hash = "sha256-kWKm6co/Vc6GL7mGeiqzP2AvL8V2bCyQmm+MnCSO77o=";
   };
 
   configurePhase = ''
