From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsystemtap: 5.2 -> 5.3
Date: Fri, 09 May 2025 13:08:58 +0000
Message-ID: <405569.patch.098b4ad72808@nixpkgs.nixlore.dev>
In-Reply-To: <405569@nixpkgs.nixlore.dev>
References: <405569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405569/commits/098b4ad72808e3a17b2bcc458e3bdd4cdcb6c4d0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libsystemtap/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libsystemtap/package.nix b/pkgs/by-name/li/libsystemtap/package.nix
index 5b6b66cc0512..43fa7d4daaa3 100644
--- a/pkgs/by-name/li/libsystemtap/package.nix
+++ b/pkgs/by-name/li/libsystemtap/package.nix
@@ -9,12 +9,12 @@
 
 stdenv.mkDerivation {
   pname = "libsystemtap";
-  version = "5.2";
+  version = "5.3";
 
   src = fetchgit {
     url = "git://sourceware.org/git/systemtap.git";
-    rev = "release-5.2";
-    hash = "sha256-SUPNarZW8vdK9hQaI2kU+rfKWIPiXB4BvJvRNC1T9tU=";
+    rev = "release-5.3";
+    hash = "sha256-W9iJ+hyowqgeq1hGcNQbvPfHpqY0Yt2W/Ng/4p6asxc=";
   };
 
   dontBuild = true;
