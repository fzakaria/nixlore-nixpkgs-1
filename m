From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] netdiscover: 0.10 -> 0.11
Date: Wed, 26 Mar 2025 15:00:45 +0000
Message-ID: <393405.patch.204b2aa3dd35@nixpkgs.nixlore.dev>
In-Reply-To: <393405@nixpkgs.nixlore.dev>
References: <393405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393405/commits/204b2aa3dd35e0f69a35e0e4c9580883edcc553a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netdiscover/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netdiscover/package.nix b/pkgs/by-name/ne/netdiscover/package.nix
index 2f7608c36ab7..c84bbbc708e7 100644
--- a/pkgs/by-name/ne/netdiscover/package.nix
+++ b/pkgs/by-name/ne/netdiscover/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation rec {
   pname = "netdiscover";
-  version = "0.10";
+  version = "0.11";
 
   src = fetchFromGitHub {
     owner = "netdiscover-scanner";
     repo = pname;
     rev = version;
-    sha256 = "sha256-Pd/Rf1G9z8sBZA5i+bzuzYUCiNI0Tv7Bz0lJDJCQU9I=";
+    sha256 = "sha256-LUM6vl6pohrTW3X9c1FaDE7j9mvMuAiDkFBKWc4KZso=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
