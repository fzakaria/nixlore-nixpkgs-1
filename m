From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firejail: 0.9.72 -> 0.9.74 (#393185)
Date: Wed, 02 Apr 2025 06:23:49 +0000
Message-ID: <395390.patch.d45e9346f030@nixpkgs.nixlore.dev>
In-Reply-To: <395390@nixpkgs.nixlore.dev>
References: <395390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395390/commits/d45e9346f03010c76f890de48c23d10d47f68fbf
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* firejail: 0.9.72 -> 0.9.74

(cherry picked from commit 334908311378eb662451bfe4c9ea61b97688cda4)
---
 pkgs/by-name/fi/firejail/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fi/firejail/package.nix b/pkgs/by-name/fi/firejail/package.nix
index b998bf6f583a..dcf9348383c4 100644
--- a/pkgs/by-name/fi/firejail/package.nix
+++ b/pkgs/by-name/fi/firejail/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation rec {
   pname = "firejail";
-  version = "0.9.72";
+  version = "0.9.74";
 
   src = fetchFromGitHub {
     owner = "netblue30";
     repo = "firejail";
     rev = version;
-    sha256 = "sha256-XAlb6SSyY2S1iWDaulIlghQ16OGvT/wBCog95/nxkog=";
+    sha256 = "sha256-BKEW2IWatzePGREAA479eaP6bJb1i2fRs/GZcyLinrM=";
   };
 
   nativeBuildInputs = [
