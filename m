From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] klipper: 0.12.0-unstable-2025-02-02 -> 0.12.0-unstable-2025-02-28
Date: Tue, 18 Feb 2025 11:01:24 +0000
Message-ID: <383076.patch.19281221fe82@nixpkgs.nixlore.dev>
In-Reply-To: <383076@nixpkgs.nixlore.dev>
References: <383076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383076/commits/19281221fe829eaf769542db2f700fb0d5e4f12e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/klipper/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/klipper/default.nix b/pkgs/servers/klipper/default.nix
index eff8d9f90208..9985e8ade473 100644
--- a/pkgs/servers/klipper/default.nix
+++ b/pkgs/servers/klipper/default.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation rec {
   pname = "klipper";
-  version = "0.12.0-unstable-2025-02-02";
+  version = "0.12.0-unstable-2025-02-28";
 
   src = fetchFromGitHub {
     owner = "KevinOConnor";
     repo = "klipper";
-    rev = "01b0e98ab21d505abcc5be83cca2b4ae1d0651eb";
-    sha256 = "sha256-p3p7GV6Y+zY7tb08e1vvAqo1Xn3UE4Ma6mCchIqC9/o=";
+    rev = "730e5951bc453d7c08b9b2a066479f2c0cd25842";
+    sha256 = "sha256-u1M4vvm5fBLseHU+rLD0aoDMjpbFsZM1G1MLIUxwlho=";
   };
 
   sourceRoot = "${src.name}/klippy";
