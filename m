From: "Juul-Mc-Goa" <jules.magois.pro@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libdjinterop: 0.22.1 -> 0.24.3
Date: Thu, 01 May 2025 12:25:39 +0000
Message-ID: <403296.patch.7561a1ec8d11@nixpkgs.nixlore.dev>
In-Reply-To: <403296@nixpkgs.nixlore.dev>
References: <403296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403296/commits/7561a1ec8d11733762cfe57e108793f3498e29dd
X-GitHub-Login: Juul-Mc-Goa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Required when updating mixxx.
---
 pkgs/by-name/li/libdjinterop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libdjinterop/package.nix b/pkgs/by-name/li/libdjinterop/package.nix
index 0b514a34a209..c5a6c7d76f78 100644
--- a/pkgs/by-name/li/libdjinterop/package.nix
+++ b/pkgs/by-name/li/libdjinterop/package.nix
@@ -18,8 +18,8 @@ stdenv.mkDerivation {
   src = fetchFromGitHub {
     owner = "xsco";
     repo = "libdjinterop";
-    rev = "0.22.1";
-    hash = "sha256-x0GbuUDmx8ooiaD/8J5VvIG239d5uDdK5H1tnwHd62c=";
+    rev = "0.24.3";
+    hash = "sha256-Fp7AwEOq2JOpL60GDAXmA15ptFeLoG79nnnPXHl1Hjw=";
   };
 
   nativeBuildInputs = [
