From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-authenticator: 1.10 -> 1.11
Date: Fri, 14 Feb 2025 01:41:25 +0000
Message-ID: <381917.patch.d5ed0c352a44@nixpkgs.nixlore.dev>
In-Reply-To: <381917@nixpkgs.nixlore.dev>
References: <381917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381917/commits/d5ed0c352a447ec58cababe15e037fd743cceec7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/google-authenticator/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/google-authenticator/package.nix b/pkgs/by-name/go/google-authenticator/package.nix
index 0334a252510f..3eacb27aabee 100644
--- a/pkgs/by-name/go/google-authenticator/package.nix
+++ b/pkgs/by-name/go/google-authenticator/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation rec {
   pname = "google-authenticator-libpam";
-  version = "1.10";
+  version = "1.11";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "google-authenticator-libpam";
     rev = version;
-    hash = "sha256-KEfwQeJIuRF+S3gPn+maDb8Fu0FRXLs2/Nlbjj2d3AE=";
+    hash = "sha256-cLMX5SdKvyQr3annc/Hhhz6XgY+BypRHASKRh6xTdmo=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
