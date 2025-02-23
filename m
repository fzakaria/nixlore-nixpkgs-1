From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] osmo-pcu: 1.5.0 - > 1.5.1
Date: Sun, 23 Feb 2025 12:14:47 +0000
Message-ID: <384500.patch.605217a3e58a@nixpkgs.nixlore.dev>
In-Reply-To: <384500@nixpkgs.nixlore.dev>
References: <384500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384500/commits/605217a3e58a659126ec927574cc7384a47fcb1d
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/osmo-pcu/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/os/osmo-pcu/package.nix b/pkgs/by-name/os/osmo-pcu/package.nix
index fa26430c0448..20068b05ef3f 100644
--- a/pkgs/by-name/os/osmo-pcu/package.nix
+++ b/pkgs/by-name/os/osmo-pcu/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation rec {
   pname = "osmo-pcu";
-  version = "1.5.0";
+  version = "1.5.1";
 
   src = fetchFromGitHub {
     owner = "osmocom";
     repo = "osmo-pcu";
     rev = version;
-    hash = "sha256-deFUitxcg0G3dXY13BqgqToJrB2FBEU/YE2yKxyaMvk=";
+    hash = "sha256-UCgnBE+Sm9MTLteo/B5Ha9I64mfKxbO61B8QA4qJdLE=";
   };
 
   postPatch = ''
