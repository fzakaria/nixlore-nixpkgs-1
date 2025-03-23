From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trafficserver: 9.2.7 -> 9.2.9
Date: Sun, 23 Mar 2025 17:44:27 +0000
Message-ID: <392457.patch.8e41f4b0223d@nixpkgs.nixlore.dev>
In-Reply-To: <392457@nixpkgs.nixlore.dev>
References: <392457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392457/commits/8e41f4b0223dcd4c25fd2b9638d72ecd5905438a
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2024-38311, CVE-2024-56195 and CVE-2024-56202.

https://lists.apache.org/thread/btofzws2yqskk2n7f01r3l1819x01023

Changes:
https://github.com/apache/trafficserver/blob/9.2.9/CHANGELOG-9.2.9
https://github.com/apache/trafficserver/blob/9.2.9/CHANGELOG-9.2.8
---
 pkgs/by-name/tr/trafficserver/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/trafficserver/package.nix b/pkgs/by-name/tr/trafficserver/package.nix
index d6cacf5434cf..e19feba730f9 100644
--- a/pkgs/by-name/tr/trafficserver/package.nix
+++ b/pkgs/by-name/tr/trafficserver/package.nix
@@ -48,11 +48,11 @@
 
 stdenv.mkDerivation rec {
   pname = "trafficserver";
-  version = "9.2.7";
+  version = "9.2.9";
 
   src = fetchzip {
     url = "mirror://apache/trafficserver/trafficserver-${version}.tar.bz2";
-    hash = "sha256-i3UTqOO3gQezL2HmQllJa+hwy03tJViyOOflW2iXBAM=";
+    hash = "sha256-itz7LodhVdevidBb8wbInp/ghDgDEZ/KTI3Ksjbg47A=";
   };
 
   # NOTE: The upstream README indicates that flex is needed for some features,
