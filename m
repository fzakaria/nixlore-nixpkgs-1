From: "misilelab" <misileminecord@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] packwiz: 0-unstable-2024-05-27 -> 0-unstable-2024-10-15
Date: Fri, 03 Jan 2025 09:16:37 +0000
Message-ID: <370541.patch.22513cc050f2@nixpkgs.nixlore.dev>
In-Reply-To: <370541@nixpkgs.nixlore.dev>
References: <370541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370541/commits/22513cc050f21dc0e8a8658f9553d76bba01893d
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: misilelab <misileminecord@gmail.com>
---
 pkgs/by-name/pa/packwiz/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pa/packwiz/package.nix b/pkgs/by-name/pa/packwiz/package.nix
index c5b3ba677089..a37e5656abeb 100644
--- a/pkgs/by-name/pa/packwiz/package.nix
+++ b/pkgs/by-name/pa/packwiz/package.nix
@@ -8,17 +8,17 @@
 
 buildGoModule {
   pname = "packwiz";
-  version = "0-unstable-2024-05-27";
+  version = "0-unstable-2024-10-15";
 
   src = fetchFromGitHub {
     owner = "packwiz";
     repo = "packwiz";
-    rev = "7b4be47578151c36e784306b36d251ec2590e50c";
-    sha256 = "sha256-XBp8Xv55R8rhhsQiWnOPH8c3fCpV/yq41ozJDcGdWfs=";
+    rev = "0626c00149a8d9a5e9f76e5640e7b8b95c064350";
+    sha256 = "sha256-eAGfLUcyjDR2oJjLK3+DiuICTqoOcIwO5wL350w6vGw=";
   };
   passthru.updateScript = unstableGitUpdater { };
 
-  vendorHash = "sha256-yL5pWbVqf6mEpgYsItLnv8nwSmoMP+SE0rX/s7u2vCg=";
+  vendorHash = "sha256-krdrLQHM///dtdlfEhvSUDV2QljvxFc2ouMVQVhN7A0=";
 
   nativeBuildInputs = [
     installShellFiles
