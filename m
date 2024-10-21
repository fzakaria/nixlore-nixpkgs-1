From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mozcdic-ut-edict2: 0-unstable-2024-07-28 -> 0-unstable-2024-10-12
Date: Mon, 21 Oct 2024 08:54:52 +0000
Message-ID: <350191.patch.2534d1c5295d@nixpkgs.nixlore.dev>
In-Reply-To: <350191@nixpkgs.nixlore.dev>
References: <350191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350191/commits/2534d1c5295d3f6fd2c95092f369974e540f5b0c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mozcdic-ut-edict2/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/mozcdic-ut-edict2/package.nix b/pkgs/by-name/mo/mozcdic-ut-edict2/package.nix
index 37551d7e0d04..356d4822b3c6 100644
--- a/pkgs/by-name/mo/mozcdic-ut-edict2/package.nix
+++ b/pkgs/by-name/mo/mozcdic-ut-edict2/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "mozcdic-ut-edict2";
-  version = "0-unstable-2024-07-28";
+  version = "0-unstable-2024-10-12";
 
   src = fetchFromGitHub {
     owner = "utuhiro78";
     repo = "mozcdic-ut-edict2";
-    rev = "b2112277d0d479b9218f42772356da3601b3e8cf";
-    hash = "sha256-DIIp8FooWxyHMrQmq+2KUGEmYHKy+H6NtHrvRldxXqc=";
+    rev = "f68299b7113080d5e1981c97db490b3075874445";
+    hash = "sha256-PdHGVudApWgQaxvAsdVui1XQR+4JHjGkhGHfcwL3wjc=";
   };
 
   installPhase = ''
