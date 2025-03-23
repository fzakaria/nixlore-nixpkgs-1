From: "Letu Ren" <fantasquex@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] doc: split lines
Date: Sun, 23 Mar 2025 14:04:39 +0000
Message-ID: <392395.patch.82f3d9b239f3@nixpkgs.nixlore.dev>
In-Reply-To: <392395@nixpkgs.nixlore.dev>
References: <392395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392395/commits/82f3d9b239f386d733ef636ab4807571fa3273af
X-GitHub-Login: FantasqueX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/hooks/cmake.section.md | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/doc/hooks/cmake.section.md b/doc/hooks/cmake.section.md
index c5aecd7576b9..e1ac1b9e527e 100644
--- a/doc/hooks/cmake.section.md
+++ b/doc/hooks/cmake.section.md
@@ -5,7 +5,8 @@ Overrides the default configure phase to run the CMake command.
 By default, we use the Make generator of CMake.
 But when Ninja is also available as a `nativeBuildInput`, this setup hook will detect that and use the ninja generator.
 
-Nix patches CMake to make CMake accept an environment variable `NIXPKGS_CMAKE_PREFIX_PATH` which is similar to `CMAKE_PREFIX_PATH`. Dependencies are added automatically to `NIXPKGS_CMAKE_PREFIX_PATH` so that packages are correctly detected by CMake.
+Nix patches CMake to make CMake accept an environment variable `NIXPKGS_CMAKE_PREFIX_PATH` which is similar to `CMAKE_PREFIX_PATH`.
+Dependencies are added automatically to `NIXPKGS_CMAKE_PREFIX_PATH` so that packages are correctly detected by CMake.
 Some additional flags are passed in to give similar behavior to configure-based packages.
 
 By default, parallel building is enabled as CMake supports parallel building almost everywhere.
