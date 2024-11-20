From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hubstaff: 1.6.26-95441346 -> 1.6.28-fafb0aba
Date: Wed, 20 Nov 2024 23:35:08 +0000
Message-ID: <357712.patch.b3e39e3ee9b2@nixpkgs.nixlore.dev>
In-Reply-To: <357712@nixpkgs.nixlore.dev>
References: <357712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357712/commits/b3e39e3ee9b2ee2113d29ffb48377363131bc056
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/hubstaff/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hu/hubstaff/package.nix b/pkgs/by-name/hu/hubstaff/package.nix
index e9b8d07a7e9e..eaf3183e2fe5 100644
--- a/pkgs/by-name/hu/hubstaff/package.nix
+++ b/pkgs/by-name/hu/hubstaff/package.nix
@@ -4,9 +4,9 @@
 , curl, writeShellScript, common-updater-scripts, xmlstarlet }:
 
 let
-  url = "https://app.hubstaff.com/download/8099-standard-linux-1-6-26-release";
-  version = "1.6.26-95441346";
-  sha256 = "sha256:0xxw2za1hmqff5y0vyrvccgldsgyb808dql548c2xqsc1qi9gbn9";
+  url = "https://app.hubstaff.com/download/8495-standard-linux-1-6-28-release/sh";
+  version = "1.6.28-fafb0aba";
+  sha256 = "sha256:1y757477hhyflk3da11fvmyyglwlp6hrii1qn3ycb0l81xyxg9s0";
 
   rpath = lib.makeLibraryPath
     [ libX11 zlib libSM libICE libXext freetype libXrender fontconfig libXft
