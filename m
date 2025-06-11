From: "Arthur Gautier" <superbaloo+registrations.github@superbaloo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "[Backport staging-25.05] libtpms: 0.10.0 -> 0.10.1"
Date: Wed, 11 Jun 2025 17:06:10 +0000
Message-ID: <415900.patch.fbdbb7796dda@nixpkgs.nixlore.dev>
In-Reply-To: <415900@nixpkgs.nixlore.dev>
References: <415900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415900/commits/fbdbb7796dda5d46c22b4b32d83dd42e6d87deec
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libtpms/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libtpms/package.nix b/pkgs/by-name/li/libtpms/package.nix
index 3d8b02318d72..4deb7b7e261e 100644
--- a/pkgs/by-name/li/libtpms/package.nix
+++ b/pkgs/by-name/li/libtpms/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation rec {
   pname = "libtpms";
-  version = "0.10.1";
+  version = "0.10.0";
 
   src = fetchFromGitHub {
     owner = "stefanberger";
     repo = "libtpms";
     rev = "v${version}";
-    sha256 = "sha256-uj06cAhepTOFxSeiBY/UVP/rtBQHLvrODe4ljU6ALOE=";
+    sha256 = "sha256-YKs/XYJ8UItOtSinl28/G9XFVzobFd4ZDKtClQDLXFk=";
   };
 
   nativeBuildInputs = [
