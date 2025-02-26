From: "kira" <67888720+koffydrop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lutris: 0.5.18 ->0.5.19
Date: Wed, 26 Feb 2025 15:56:58 +0000
Message-ID: <385282.patch.5496a2c06829@nixpkgs.nixlore.dev>
In-Reply-To: <385282@nixpkgs.nixlore.dev>
References: <385282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385282/commits/5496a2c06829cb5a5767ad9b3f74d4cd1808bac3
X-GitHub-Login: koffydrop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to latest version.
---
 pkgs/applications/misc/lutris/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/lutris/default.nix b/pkgs/applications/misc/lutris/default.nix
index ecd4d2c1c6a0..e438351f1906 100644
--- a/pkgs/applications/misc/lutris/default.nix
+++ b/pkgs/applications/misc/lutris/default.nix
@@ -74,13 +74,13 @@ let
 in
 buildPythonApplication rec {
   pname = "lutris-unwrapped";
-  version = "0.5.18";
+  version = "0.5.19";
 
   src = fetchFromGitHub {
     owner = "lutris";
     repo = "lutris";
     rev = "v${version}";
-    hash = "sha256-dI5hqWBWrOGYUEM9Mfm7bTh7BEc4e+T9gJeiZ3BiqmE=";
+    hash = "sha256-CAXKnx5+60MITRM8enkYgFl5ZKM6HCXhCYNyG7kHhuQ=";
   };
 
   nativeBuildInputs = [
