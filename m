From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libfilezilla: 0.47.0 -> 0.48.0
Date: Sat, 29 Jun 2024 12:38:38 +0000
Message-ID: <323361.patch.b47cc76f06cb@nixpkgs.nixlore.dev>
In-Reply-To: <323361@nixpkgs.nixlore.dev>
References: <323361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323361/commits/b47cc76f06cb5634b473cad5ed969d0f46028fa2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libfilezilla/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libfilezilla/default.nix b/pkgs/development/libraries/libfilezilla/default.nix
index 4076e5325c93..bbae2d791e17 100644
--- a/pkgs/development/libraries/libfilezilla/default.nix
+++ b/pkgs/development/libraries/libfilezilla/default.nix
@@ -12,11 +12,11 @@
 
 stdenv.mkDerivation rec {
   pname = "libfilezilla";
-  version = "0.47.0";
+  version = "0.48.0";
 
   src = fetchurl {
     url = "https://download.filezilla-project.org/${pname}/${pname}-${version}.tar.xz";
-    hash = "sha256-YYpYa2E773EKYzxCv92mFmbLsPyKkq1JA2HQvJHFg0E=";
+    hash = "sha256-WaaZ8pahPXpgDxj4xJiwOtNJppFEJNIfsi+Z+41NDdU=";
   };
 
   nativeBuildInputs = [ autoreconfHook pkg-config ];
