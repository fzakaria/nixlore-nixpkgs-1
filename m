From: "nix" <rwstauffer72@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rosie: 1.3.0 -> 1.4.0
Date: Tue, 17 Oct 2023 01:56:46 +0000
Message-ID: <261541.patch.634ceb1fbc23@nixpkgs.nixlore.dev>
In-Reply-To: <261541@nixpkgs.nixlore.dev>
References: <261541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261541/commits/634ceb1fbc230ea1561a617bce5e4251f0a8fdf1
X-GitHub-Login: nixith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.com/rosie-pattern-language/rosie/-/blob/master/CHANGELOG
---
 pkgs/tools/text/rosie/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/text/rosie/default.nix b/pkgs/tools/text/rosie/default.nix
index 190fd4944d15..9b6cdef575fd 100644
--- a/pkgs/tools/text/rosie/default.nix
+++ b/pkgs/tools/text/rosie/default.nix
@@ -3,16 +3,16 @@
 , fetchgit
 , libbsd
 , readline
+,
 }:
-
 stdenv.mkDerivation rec {
   pname = "rosie";
-  version = "1.3.0";
+  version = "1.4.0";
 
   src = fetchgit {
     url = "https://gitlab.com/rosie-pattern-language/rosie";
-    rev = "9303e04ae2cffabdda6ccc4e2a351a47218615ff";
-    sha256 = "1smh760baf43hr56p6rh4khz3shyzda5lqva4ffxwchl7yy7r82j";
+    rev = "79605830e32dff33544f9ebe7d7be752c29424b5";
+    sha256 = "sha256-n7Tem/4ZjizfCPT21teYK2wZ/gVpgjHUim9s7soEwbM=";
     fetchSubmodules = true;
   };
 
