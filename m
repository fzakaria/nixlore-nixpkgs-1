From: "koolkdev" <koolkdev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 60/72] Update vcpkg and change osx target to be consistent (#46)
Date: Tue, 01 Apr 2025 12:37:23 +0000
Message-ID: <395161.patch.8abfdf301895@nixpkgs.nixlore.dev>
In-Reply-To: <395161@nixpkgs.nixlore.dev>
References: <395161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395161/commits/8abfdf3018951470dc80e9028e293029ffd584fd
X-GitHub-Login: Hyphastorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 CMakePresets.json | 2 +-
 vcpkg             | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/CMakePresets.json b/CMakePresets.json
index 887ca80415bb..f926969029bf 100644
--- a/CMakePresets.json
+++ b/CMakePresets.json
@@ -43,7 +43,7 @@
         "default"
       ],
       "cacheVariables": {
-        "VCPKG_OSX_DEPLOYMENT_TARGET": "13.3"
+        "VCPKG_OSX_DEPLOYMENT_TARGET": "13.4"
       }
     },
     {
diff --git a/vcpkg b/vcpkg
index a34c873a9717..c82f74667287 160000
--- a/vcpkg
+++ b/vcpkg
@@ -1 +1 @@
-Subproject commit a34c873a9717a888f58dc05268dea15592c2f0ff
+Subproject commit c82f74667287d3dc386bce81e44964370c91a289
