From: "brokenpip3" <brokenpip3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] bats.libraries.bats-file: 0.3.0 -> 0.4.0
Date: Sun, 05 Nov 2023 13:22:09 +0000
Message-ID: <265652.patch.a1df20a561b2@nixpkgs.nixlore.dev>
In-Reply-To: <265652@nixpkgs.nixlore.dev>
References: <265652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265652/commits/a1df20a561b2b9ba7efed6485e8b20627b82b847
X-GitHub-Login: brokenpip3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/bats/libraries.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/bats/libraries.nix b/pkgs/development/interpreters/bats/libraries.nix
index 9e60a4dc992c..d8d9eb4ab550 100644
--- a/pkgs/development/interpreters/bats/libraries.nix
+++ b/pkgs/development/interpreters/bats/libraries.nix
@@ -25,12 +25,12 @@
 
   bats-file = stdenv.mkDerivation rec {
     pname = "bats-file";
-    version = "0.3.0";
+    version = "0.4.0";
     src = fetchFromGitHub {
       owner = "bats-core";
       repo = "bats-file";
       rev = "v${version}";
-      sha256 = "sha256-3xevy0QpwNZrEe+2IJq58tKyxQzYx8cz6dD2nz7fYUM=";
+      sha256 = "sha256-NJzpu1fGAw8zxRKFU2awiFM2Z3Va5WONAD2Nusgrf4o=";
     };
     dontBuild = true;
     installPhase = ''
