From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.tensorflow-metadata: update patch, umbreak
Date: Thu, 14 Nov 2024 19:12:24 +0000
Message-ID: <355971.patch.079287295068@nixpkgs.nixlore.dev>
In-Reply-To: <355971@nixpkgs.nixlore.dev>
References: <355971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355971/commits/079287295068277c67adc0e2dcd5a8dfe1206307
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a691d6f94445bba9711b8b3e1da4c530b451b1b6)
---
 .../python-modules/tensorflow-metadata/build.patch     | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/tensorflow-metadata/build.patch b/pkgs/development/python-modules/tensorflow-metadata/build.patch
index 5b570bf72062..75a774535947 100644
--- a/pkgs/development/python-modules/tensorflow-metadata/build.patch
+++ b/pkgs/development/python-modules/tensorflow-metadata/build.patch
@@ -2,14 +2,12 @@ diff --git a/setup.py b/setup.py
 index 7a09b2f..94c5aa6 100644
 --- a/setup.py
 +++ b/setup.py
-@@ -137,8 +137,5 @@ setup(
-     long_description_content_type='text/markdown',
+@@ -141,8 +141,4 @@ setup(
      keywords='tensorflow metadata tfx',
      download_url='https://github.com/tensorflow/metadata/tags',
--    requires=[],
+     requires=[],
 -    cmdclass={
 -        'build': _BuildCommand,
 -        'bazel_build': _BazelBuildCommand,
--    })
-+    requires=[]
-+    )
+-    },
+ )
