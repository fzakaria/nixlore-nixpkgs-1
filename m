From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] opendmarc: 1.3.3 -> 1.4.2
Date: Sun, 07 Jan 2024 11:23:23 +0000
Message-ID: <279340.patch.27974dbb4e33@nixpkgs.nixlore.dev>
In-Reply-To: <279340@nixpkgs.nixlore.dev>
References: <279340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279340/commits/27974dbb4e3388c7d3c173819e2d25450146c7aa
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/trusteddomainproject/OpenDMARC/releases/tag/rel-opendmarc-1-4-0
https://github.com/trusteddomainproject/OpenDMARC/releases/tag/rel-opendmarc-1-4-1
https://github.com/trusteddomainproject/OpenDMARC/releases/tag/rel-opendmarc-1-4-1-1
https://github.com/trusteddomainproject/OpenDMARC/releases/tag/rel-opendmarc-1-4-2
(cherry picked from commit f876c6c0047c255aa6cbadcb4e9e283fabe6bb3d)
---
 pkgs/development/libraries/opendmarc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/opendmarc/default.nix b/pkgs/development/libraries/opendmarc/default.nix
index 0dedfa3a85ed..4fbd7d1b7b69 100644
--- a/pkgs/development/libraries/opendmarc/default.nix
+++ b/pkgs/development/libraries/opendmarc/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "opendmarc";
-  version = "1.3.3";
+  version = "1.4.2";
 
   src = fetchFromGitHub {
     owner = "trusteddomainproject";
     repo = "opendmarc";
     rev = "rel-opendmarc-${builtins.replaceStrings [ "." ] [ "-" ] version}";
-    sha256 = "sha256-SQH85FLfVEEtYhR1+A1XxCDMiTjDgLQX6zifbLxCa5c=";
+    hash = "sha256-vnWtTvHhzCed7P6rN3wAz6zfRvtV0cLn5GhDxLF8H3c=";
   };
 
   outputs = [ "bin" "dev" "out" "doc" ];
