From: "aktaboot" <akhtaboot@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] framework-laptop-kmod: 0-unstable-2024-01-02 -> 0-unstable-2024-05-06
Date: Fri, 06 Sep 2024 13:47:53 +0000
Message-ID: <340097.patch.d8644ccef8a1@nixpkgs.nixlore.dev>
In-Reply-To: <340097@nixpkgs.nixlore.dev>
References: <340097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340097/commits/d8644ccef8a126f7e52015c0c672b2162b23bac9
X-GitHub-Login: aktaboot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/framework-laptop-kmod/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/framework-laptop-kmod/default.nix b/pkgs/os-specific/linux/framework-laptop-kmod/default.nix
index c31ce1b84b6b..ac4e7ebb1c93 100644
--- a/pkgs/os-specific/linux/framework-laptop-kmod/default.nix
+++ b/pkgs/os-specific/linux/framework-laptop-kmod/default.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation rec {
   pname = "framework-laptop-kmod";
-  version = "0-unstable-2024-01-02";
+  version = "0-unstable-2024-05-06";
 
   src = fetchFromGitHub {
     owner = "DHowett";
     repo = "framework-laptop-kmod";
-    rev = "a9e8db9ba2959b75c1fb820ffac8fa189f0f63c3";
-    hash = "sha256-Ai/OxvkaKPltri8R0oyfmxQLUVfaj6Q8vebrhmWYhUU=";
+    rev = "cfff3d242c11dc3ebfa70e7771ee1c094bf2f368";
+    hash = "sha256-B9KUiGrizl8+1lZctUSmvw9VXL5wDuuWgzVffbG1Rbk=";
   };
 
   nativeBuildInputs = kernel.moduleBuildDependencies;
