From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sbt-extras: 2025-05-25 -> 2025-06-15
Date: Mon, 30 Jun 2025 07:36:53 +0000
Message-ID: <421176.patch.972779629736@nixpkgs.nixlore.dev>
In-Reply-To: <421176@nixpkgs.nixlore.dev>
References: <421176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421176/commits/9727796297361ad4d6badf996ba180e8c29bd36c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sb/sbt-extras/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sb/sbt-extras/package.nix b/pkgs/by-name/sb/sbt-extras/package.nix
index e60ed6836183..1b0cd3040e47 100644
--- a/pkgs/by-name/sb/sbt-extras/package.nix
+++ b/pkgs/by-name/sb/sbt-extras/package.nix
@@ -18,14 +18,14 @@
 
 stdenv.mkDerivation rec {
   pname = "sbt-extras";
-  rev = "93e16846ed81a02d167144968ee4452a49c23bfa";
-  version = "2025-05-25";
+  rev = "b317f2ef85a28d8e1ee1566a1ad7937b2c3888ec";
+  version = "2025-06-15";
 
   src = fetchFromGitHub {
     owner = "paulp";
     repo = "sbt-extras";
     inherit rev;
-    sha256 = "twvdg5wilxa794txmnUqHzdbyrwjxqKaybCgbAwOQ8I=";
+    sha256 = "xfd/jgGsbkuHrWAujglKlGFtMa3iigzhHZaI5I1XZN4=";
   };
 
   dontBuild = true;
