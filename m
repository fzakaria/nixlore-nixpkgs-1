From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] notmuch-bower: 1.1 -> 1.1.1
Date: Sat, 12 Apr 2025 00:45:11 +0000
Message-ID: <398043.patch.6e27178dcee0@nixpkgs.nixlore.dev>
In-Reply-To: <398043@nixpkgs.nixlore.dev>
References: <398043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398043/commits/6e27178dcee00ce4ba27f16d76302a371818cab1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/notmuch-bower/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/no/notmuch-bower/package.nix b/pkgs/by-name/no/notmuch-bower/package.nix
index 1bb1c050171d..09262d8bfce0 100644
--- a/pkgs/by-name/no/notmuch-bower/package.nix
+++ b/pkgs/by-name/no/notmuch-bower/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation rec {
   pname = "notmuch-bower";
-  version = "1.1";
+  version = "1.1.1";
 
   src = fetchFromGitHub {
     owner = "wangp";
     repo = "bower";
     rev = version;
-    sha256 = "sha256-CqA9JU/ujqIn/NvtbPtSWxKDYCv4oDdLCgbf2jj9Av4=";
+    sha256 = "sha256-THIMCIk6ugPpogfQ5DTHIgFD7no5IIVYfz2mqBvKBlY=";
   };
 
   nativeBuildInputs = [
