From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darcs-to-git: 0-unstable-2024-09-30 -> 0-unstable-2024-11-07
Date: Fri, 22 Nov 2024 11:40:13 +0000
Message-ID: <358121.patch.6b816b8d2f61@nixpkgs.nixlore.dev>
In-Reply-To: <358121@nixpkgs.nixlore.dev>
References: <358121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358121/commits/6b816b8d2f611251bc815bbbca47c3183a437a5a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/darcs-to-git/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/da/darcs-to-git/package.nix b/pkgs/by-name/da/darcs-to-git/package.nix
index 8ab4a7d63f85..0c3111b0d212 100644
--- a/pkgs/by-name/da/darcs-to-git/package.nix
+++ b/pkgs/by-name/da/darcs-to-git/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation {
   pname = "darcs-to-git";
-  version = "0-unstable-2024-09-30";
+  version = "0-unstable-2024-11-07";
 
   src = fetchFromGitHub {
     owner = "purcell";
     repo = "darcs-to-git";
-    rev = "9d556cb7daa06b9de3cb97487b98bab2869a7fe7";
-    hash = "sha256-0GKSzqgJgi1w4uZOqixp/F6i7hK2ZmuQI0px8FEDFXM=";
+    rev = "7b7bbc653c953772edffc2378cc0b2fe7632e1fa";
+    hash = "sha256-94tHR4zLaXERQM2Eyy/S3DW/f0jGasA0i3FMF8I5tIo=";
   };
 
   patchPhase =
