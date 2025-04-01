From: "koolkdev" <koolkdev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/72] add new lines
Date: Tue, 01 Apr 2025 12:36:26 +0000
Message-ID: <395161.patch.fc99b54ed3ee@nixpkgs.nixlore.dev>
In-Reply-To: <395161@nixpkgs.nixlore.dev>
References: <395161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395161/commits/fc99b54ed3ee3fd61b941c75b546fca136830d23
X-GitHub-Login: Hyphastorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .clang-format                  | 2 +-
 CMakeLists.txt                 | 2 +-
 CMakePresets.json              | 6 ++++--
 vcpkg.json                     | 2 +-
 wfs-extract/src/main.cpp       | 2 +-
 wfs-file-injector/src/main.cpp | 2 +-
 6 files changed, 9 insertions(+), 7 deletions(-)

diff --git a/.clang-format b/.clang-format
index b51a83849ed1..fe5b490e922d 100644
--- a/.clang-format
+++ b/.clang-format
@@ -1 +1 @@
-{BasedOnStyle: Chromium, ColumnLimit: 120}
\ No newline at end of file
+{BasedOnStyle: Chromium, ColumnLimit: 120}
diff --git a/CMakeLists.txt b/CMakeLists.txt
index d2bfc20ebfcd..544a21421999 100644
--- a/CMakeLists.txt
+++ b/CMakeLists.txt
@@ -6,4 +6,4 @@ add_subdirectory(wfslib)
 
 add_subdirectory(wfs-extract)
 add_subdirectory(wfs-file-injector)
-#add_subdirectory(wfs-fuse)
\ No newline at end of file
+#add_subdirectory(wfs-fuse)
diff --git a/CMakePresets.json b/CMakePresets.json
index cce56e69e07c..db910256fc50 100644
--- a/CMakePresets.json
+++ b/CMakePresets.json
@@ -19,7 +19,9 @@
     },
     {
       "name": "windows-static",
-      "inherits": ["default"],
+      "inherits": [
+        "default"
+      ],
       "generator": "Ninja",
       "cacheVariables": {
         "VCPKG_TARGET_TRIPLET": "$env{VSCMD_ARG_TGT_ARCH}-windows-static",
@@ -40,4 +42,4 @@
       "configuration": "Release"
     }
   ]
-}
\ No newline at end of file
+}
diff --git a/vcpkg.json b/vcpkg.json
index 4c6017a4f6f3..00a0568e9922 100644
--- a/vcpkg.json
+++ b/vcpkg.json
@@ -9,4 +9,4 @@
     "boost-program-options",
     "cryptopp"
   ]
-}
\ No newline at end of file
+}
diff --git a/wfs-extract/src/main.cpp b/wfs-extract/src/main.cpp
index 43046425106f..6eb0640f16d0 100644
--- a/wfs-extract/src/main.cpp
+++ b/wfs-extract/src/main.cpp
@@ -142,4 +142,4 @@ int main(int argc, char* argv[]) {
     return 1;
   }
   return 0;
-}
\ No newline at end of file
+}
diff --git a/wfs-file-injector/src/main.cpp b/wfs-file-injector/src/main.cpp
index 810faa75772b..3f10573cd82e 100644
--- a/wfs-file-injector/src/main.cpp
+++ b/wfs-file-injector/src/main.cpp
@@ -137,4 +137,4 @@ int main(int argc, char* argv[]) {
     return 1;
   }
   return 0;
-}
\ No newline at end of file
+}
