From: "Josh Rickmar" <jrick@zettaport.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oksh: 7.5 -> 7.6
Date: Sat, 14 Dec 2024 20:49:21 +0000
Message-ID: <365246.patch.66ee521b92e2@nixpkgs.nixlore.dev>
In-Reply-To: <365246@nixpkgs.nixlore.dev>
References: <365246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365246/commits/66ee521b92e252d260941631cf7e01ad347048d1
X-GitHub-Login: jrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ok/oksh/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ok/oksh/package.nix b/pkgs/by-name/ok/oksh/package.nix
index 8d73437a0cbe..b89897261658 100644
--- a/pkgs/by-name/ok/oksh/package.nix
+++ b/pkgs/by-name/ok/oksh/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation rec {
   pname = "oksh";
-  version = "7.5";
+  version = "7.6";
 
   src = fetchFromGitHub {
     owner = "ibara";
     repo = pname;
     rev = "${pname}-${version}";
-    sha256 = "sha256-r75jjH1E7/36b0ebjsZK7rAuOHEyaIta5Bi8nB4zVjo=";
+    hash = "sha256-iEV0ibEXwJioBaKN2Tuy0+SaVs8q0Ac4bImP8zhI7oI=";
   };
 
   strictDeps = true;
