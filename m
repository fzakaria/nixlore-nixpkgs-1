From: "js6pak" <me@6pak.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] gpu-screen-recorder-gtk: 5.1.6 -> 5.3.0
Date: Sun, 11 May 2025 13:12:58 +0000
Message-ID: <406168.patch.281bffb2d05d@nixpkgs.nixlore.dev>
In-Reply-To: <406168@nixpkgs.nixlore.dev>
References: <406168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406168/commits/281bffb2d05d67217cb6eaf9f0e3a6d43ed080b0
X-GitHub-Login: rezarajan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpu-screen-recorder-gtk/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gp/gpu-screen-recorder-gtk/package.nix b/pkgs/by-name/gp/gpu-screen-recorder-gtk/package.nix
index 11ced0c9a965..31adc160b7de 100644
--- a/pkgs/by-name/gp/gpu-screen-recorder-gtk/package.nix
+++ b/pkgs/by-name/gp/gpu-screen-recorder-gtk/package.nix
@@ -24,12 +24,12 @@
 
 stdenv.mkDerivation rec {
   pname = "gpu-screen-recorder-gtk";
-  version = "5.1.6";
+  version = "5.3.0";
 
   src = fetchgit {
     url = "https://repo.dec05eba.com/${pname}";
     tag = version;
-    hash = "sha256-/0TyqSFBZ/6xwJnX8ePEQTSwrwgi5R8fmRw3wTS/6a8=";
+    hash = "sha256-jrcaUQXoSwZq9HILX5+rDBj+9/N3l7hUWZHZHS653UI=";
   };
 
   nativeBuildInputs = [
