From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librime-lua: 0-unstable-2024-12-21 -> 0-unstable-2025-07-07
Date: Fri, 04 Jul 2025 17:44:46 +0000
Message-ID: <422473.patch.22984031f5cb@nixpkgs.nixlore.dev>
In-Reply-To: <422473@nixpkgs.nixlore.dev>
References: <422473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422473/commits/22984031f5cb64b4648efa859647be188a07ccf0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librime-lua/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/librime-lua/package.nix b/pkgs/by-name/li/librime-lua/package.nix
index b503fecfb138..0c988e2b8b62 100644
--- a/pkgs/by-name/li/librime-lua/package.nix
+++ b/pkgs/by-name/li/librime-lua/package.nix
@@ -8,13 +8,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "librime-lua";
-  version = "0-unstable-2024-12-21";
+  version = "0-unstable-2025-07-07";
 
   src = fetchFromGitHub {
     owner = "hchunhui";
     repo = "librime-lua";
-    rev = "e3912a4b3ac2c202d89face3fef3d41eb1d7fcd6";
-    hash = "sha256-zx0F41szn5qlc2MNjt1vizLIsIFQ67fp5cb8U8UUgtY=";
+    rev = "68f9c364a2d25a04c7d4794981d7c796b05ab627";
+    hash = "sha256-m7/qXdIlMMHscDDcFmusNuOR0cuzPpDQdprqRci8qZw=";
   };
 
   propagatedBuildInputs = [ lua ];
