From: "koolkdev" <koolkdev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/72] update cmake & wfslib
Date: Tue, 01 Apr 2025 12:36:28 +0000
Message-ID: <395161.patch.e685e1323d38@nixpkgs.nixlore.dev>
In-Reply-To: <395161@nixpkgs.nixlore.dev>
References: <395161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395161/commits/e685e1323d386d2a03970494bf2a2156b26a52ca
X-GitHub-Login: Hyphastorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 CMakeLists.txt | 4 ++--
 wfslib         | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/CMakeLists.txt b/CMakeLists.txt
index 544a21421999..707f8c1717f2 100644
--- a/CMakeLists.txt
+++ b/CMakeLists.txt
@@ -1,6 +1,6 @@
-cmake_minimum_required (VERSION 3.19)
+cmake_minimum_required(VERSION 3.18)
 
-project (wfs-tools)
+project(wfs-tools)
 
 add_subdirectory(wfslib)
 
diff --git a/wfslib b/wfslib
index 49e0d787c076..057368c77a23 160000
--- a/wfslib
+++ b/wfslib
@@ -1 +1 @@
-Subproject commit 49e0d787c076c8fdece3641f5764b89b4a9729d6
+Subproject commit 057368c77a2357b20cfc6e040eed555733327f77
