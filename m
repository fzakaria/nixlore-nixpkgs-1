From: =?utf-8?q?Christina_S=C3=B8rensen?= <ces@fem.gg>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eza: 0.20.13 -> 0.20.14
Date: Thu, 26 Dec 2024 09:19:46 +0000
Message-ID: <368277.patch.352c0b9cd97d@nixpkgs.nixlore.dev>
In-Reply-To: <368277@nixpkgs.nixlore.dev>
References: <368277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368277/commits/352c0b9cd97d6d705f213fab3cdb363e5bcfdd3b
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/eza-community/eza/releases/tag/v0.20.14
---
 pkgs/by-name/ez/eza/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ez/eza/package.nix b/pkgs/by-name/ez/eza/package.nix
index f6fa8b85e868..db32be221bc0 100644
--- a/pkgs/by-name/ez/eza/package.nix
+++ b/pkgs/by-name/ez/eza/package.nix
@@ -15,16 +15,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "eza";
-  version = "0.20.13";
+  version = "0.20.14";
 
   src = fetchFromGitHub {
     owner = "eza-community";
     repo = "eza";
     rev = "v${version}";
-    hash = "sha256-5+L0YSh/FLixCMlb8CpXCMBHIL1wIOo9WOpcRemTpCg=";
+    hash = "sha256-5sZlpJ7xzQsjvECN4pjPndM39qonbgNy4zew6AE06D0=";
   };
 
-  cargoHash = "sha256-kkn2NuPYdXdIoK4mrM1aPzDVN8ByeMBMW+ewnyj96j4=";
+  cargoHash = "sha256-A8vE2Q/HEMgX6HC+nwR63Kr84gy2iZ5BzYDzaZz/h9Q=";
 
   nativeBuildInputs = [
     cmake
