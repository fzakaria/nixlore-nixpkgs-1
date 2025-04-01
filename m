From: "koolkdev" <koolkdev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/72] Support LLVM14 + update documentation (#7)
Date: Tue, 01 Apr 2025 12:36:40 +0000
Message-ID: <395161.patch.6c2ba88fd716@nixpkgs.nixlore.dev>
In-Reply-To: <395161@nixpkgs.nixlore.dev>
References: <395161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395161/commits/6c2ba88fd716bcbb342c58108de8cab379037646
X-GitHub-Login: Hyphastorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also update vcpkg
---
 README.md | 2 +-
 vcpkg     | 2 +-
 wfslib    | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/README.md b/README.md
index 60d53243bc36..43289ccbd836 100644
--- a/README.md
+++ b/README.md
@@ -93,7 +93,7 @@ sudo wfs-fuse /dev/sdb /mnt --otp otp.bin --seeprom seeprom.bin -o default_permi
 
 ## Build
 Requirements:
-* Visual Studio 2022 / GCC 12+ / ~~LLVM 13+~~
+* Visual Studio 2022 / GCC 11+ / LLVM 14+
 * CMake 3.20+
 * Ninja
 
diff --git a/vcpkg b/vcpkg
index abf52dd1adb4..e809a42f8756 160000
--- a/vcpkg
+++ b/vcpkg
@@ -1 +1 @@
-Subproject commit abf52dd1adb482e21fb89d1125d4fed6b79dfc07
+Subproject commit e809a42f87565e803b2178a0c11263f462d1800a
diff --git a/wfslib b/wfslib
index 4b9c413a5a40..24dc38e8ada2 160000
--- a/wfslib
+++ b/wfslib
@@ -1 +1 @@
-Subproject commit 4b9c413a5a4083e24bb6b3955fa9ac989c4a3dd2
+Subproject commit 24dc38e8ada2c4b92c5997f71975a56e7345ccdc
