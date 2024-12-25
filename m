From: "Sergei Zimmerman" <145775305+xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] ecwolf: don't use pname in fetchFromBitbucket
Date: Wed, 25 Dec 2024 20:07:24 +0000
Message-ID: <368178.patch.81ec266e5915@nixpkgs.nixlore.dev>
In-Reply-To: <368178@nixpkgs.nixlore.dev>
References: <368178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368178/commits/81ec266e5915c82fcde7d7f9aadf3ca072a0a0c3
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is discouraged. See https://github.com/NixOS/nixpkgs/issues/277994.
---
 pkgs/by-name/ec/ecwolf/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ec/ecwolf/package.nix b/pkgs/by-name/ec/ecwolf/package.nix
index 76d679f8a80d..6faeba5aa5c0 100644
--- a/pkgs/by-name/ec/ecwolf/package.nix
+++ b/pkgs/by-name/ec/ecwolf/package.nix
@@ -23,8 +23,8 @@ stdenv.mkDerivation rec {
   version = "1.4.1";
 
   src = fetchFromBitbucket {
-    owner = pname;
-    repo = pname;
+    owner = "ecwolf";
+    repo = "ecwolf";
     rev = version;
     sha256 = "V2pSP8i20zB50WtUMujzij+ISSupdQQ/oCYYrOaTU1g=";
   };
