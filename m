From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qbec: 0.16.2 -> 0.16.3
Date: Thu, 12 Dec 2024 08:52:29 +0000
Message-ID: <364517.patch.56bdda785521@nixpkgs.nixlore.dev>
In-Reply-To: <364517@nixpkgs.nixlore.dev>
References: <364517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364517/commits/56bdda785521767e11f90367d0b5f16f8fc72aed
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qb/qbec/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/qb/qbec/package.nix b/pkgs/by-name/qb/qbec/package.nix
index 3024e29a8fee..7989ebe551d2 100644
--- a/pkgs/by-name/qb/qbec/package.nix
+++ b/pkgs/by-name/qb/qbec/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule rec {
   pname = "qbec";
-  version = "0.16.2";
+  version = "0.16.3";
 
   src = fetchFromGitHub {
     owner = "splunk";
     repo = "qbec";
     rev = "v${version}";
-    sha256 = "sha256-BNVQu4SJl5JsJMEoyfq4ZIo8vGDKyNPdYrKJI/oLxeQ=";
+    sha256 = "sha256-zi8UPDJxa6SJslVTi6uOxph/au42LPRSCZ/oohXPYFs=";
   };
 
-  vendorHash = "sha256-TcIiSoKIS0PX8Jk6dBpc4BJAzR7YeSu9pay/grOQs5w=";
+  vendorHash = "sha256-n0z4kErg0Y3uSwF8tCqM2AJs5rCuHOZONjhqMPSmeK4=";
 
   doCheck = false;
 
