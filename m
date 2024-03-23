From: "Pablo Ovelleiro Corral" <mail@pablo.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Update pkgs/by-name/md/mdk3-master/package.nix
Date: Sat, 23 Mar 2024 22:13:51 +0000
Message-ID: <298469.patch.205dab863cbb@nixpkgs.nixlore.dev>
In-Reply-To: <298469@nixpkgs.nixlore.dev>
References: <298469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298469/commits/205dab863cbbed1cb405fd6704bfab64b5e9f1ea
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Peder Bergebakken Sundt <pbsds@hotmail.com>
---
 pkgs/by-name/md/mdk3-master/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/md/mdk3-master/package.nix b/pkgs/by-name/md/mdk3-master/package.nix
index e694093b9f88..bc97e1d0e9e0 100644
--- a/pkgs/by-name/md/mdk3-master/package.nix
+++ b/pkgs/by-name/md/mdk3-master/package.nix
@@ -6,7 +6,7 @@
 
 stdenv.mkDerivation rec {
   pname = "mdk3-master";
-  version = "unstable-2015-05-24";
+  version = "6-unstable-2015-05-24";
 
   src = fetchFromGitHub {
     owner = "charlesxsh";
