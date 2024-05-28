From: "Guanran Wang" <guanran928@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pwvucontrol: 0.4 -> 0.4.1
Date: Tue, 28 May 2024 23:38:00 +0000
Message-ID: <315461.patch.b87082189602@nixpkgs.nixlore.dev>
In-Reply-To: <315461@nixpkgs.nixlore.dev>
References: <315461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315461/commits/b87082189602d22579bdc689aee89c4bfbe7eadf
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/saivert/pwvucontrol/compare/0.4...0.4.1
---
 pkgs/by-name/pw/pwvucontrol/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pw/pwvucontrol/package.nix b/pkgs/by-name/pw/pwvucontrol/package.nix
index 5bf1616c2aaf..f72eabfba189 100644
--- a/pkgs/by-name/pw/pwvucontrol/package.nix
+++ b/pkgs/by-name/pw/pwvucontrol/package.nix
@@ -35,13 +35,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "pwvucontrol";
-  version = "0.4";
+  version = "0.4.1";
 
   src = fetchFromGitHub {
     owner = "saivert";
     repo = "pwvucontrol";
     rev = version;
-    hash = "sha256-VwoxV7+TuZnkkdmpGHH/uyKoV2E7q71GKgkoVWUefxM=";
+    hash = "sha256-soxB8pbbyYe1EXtopq1OjoklEDJrwK6od4nFLDwb8LY=";
   };
 
   cargoDeps = rustPlatform.importCargoLock {
