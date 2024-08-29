From: "Elmo Todurov" <elmo_git@todurov.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tome2: 2.4 -> 2.4-unstable-2025-02-17
Date: Thu, 29 Aug 2024 14:04:29 +0000
Message-ID: <338189.patch.424169091cab@nixpkgs.nixlore.dev>
In-Reply-To: <338189@nixpkgs.nixlore.dev>
References: <338189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338189/commits/424169091cab52bfef50637428d06e8d750b7e35
X-GitHub-Login: cizra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes compilation with modern compilers.
Fixes crash during startup of tome-x11 on Wayland.
---
 pkgs/by-name/to/tome2/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/to/tome2/package.nix b/pkgs/by-name/to/tome2/package.nix
index 5542012bd665..59f032905827 100644
--- a/pkgs/by-name/to/tome2/package.nix
+++ b/pkgs/by-name/to/tome2/package.nix
@@ -30,13 +30,13 @@ let
 in
 stdenv.mkDerivation {
   inherit pname;
-  version = "2.4";
+  version = "2.4-unstable-2025-02-17";
 
   src = fetchFromGitHub {
     owner = "tome2";
     repo = "tome2";
-    rev = "2209ab83f31967b6ca0b1ba6ef298bde5a82fbd4";
-    hash = "sha256-bZx+v7soiRqsfpeNZBJmtyVXBSIjujRZ+SypEuctIG8=";
+    rev = "3892fbcb1c2446afcb0c34f59e2a24f78ae672c4";
+    hash = "sha256-E6T5ZnsAzZ4cy2S8WvB0k3W4XGFsiA3TKTCSBqje+tw=";
   };
 
   buildInputs = [
