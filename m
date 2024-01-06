From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] firefox-beta-unwrapped: 121.0b9 -> 122.0b6
Date: Sat, 06 Jan 2024 12:34:09 +0000
Message-ID: <279153.patch.0db5365a712a@nixpkgs.nixlore.dev>
In-Reply-To: <279153@nixpkgs.nixlore.dev>
References: <279153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279153/commits/0db5365a712afb4b7045f314678fdb1299d6bb1b
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/firefox/packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/packages.nix b/pkgs/applications/networking/browsers/firefox/packages.nix
index 1362af5f7dee..6f0551e91f1f 100644
--- a/pkgs/applications/networking/browsers/firefox/packages.nix
+++ b/pkgs/applications/networking/browsers/firefox/packages.nix
@@ -33,11 +33,11 @@
 
   firefox-beta = buildMozillaMach rec {
     pname = "firefox-beta";
-    version = "121.0b9";
+    version = "122.0b6";
     applicationName = "Mozilla Firefox Beta";
     src = fetchurl {
       url = "mirror://mozilla/firefox/releases/${version}/source/firefox-${version}.source.tar.xz";
-      sha512 = "a107ba7127f40763325335136c5aeaf6d873dd9ca1c8ca95d93e96b377b41a0974056c84e8323c51ed57e01a2e4ef9996ef2ee2d804053aa2226bd837026523a";
+      sha512 = "3a0efb840502763e022d87dd13c2affd751dd50dfce8999ba12ac039b1c1558f87829dcb676995595ac089d58f8503dd2e9eb93ff6ec2484cf1e2070ad4a3a42";
     };
 
     meta = {
