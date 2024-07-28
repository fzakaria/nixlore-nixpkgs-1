From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.it87: unstable-2022-02-26 -> unstable-2024-06-09
Date: Sun, 28 Jul 2024 22:58:01 +0000
Message-ID: <330743.patch.b959ca09fb9a@nixpkgs.nixlore.dev>
In-Reply-To: <330743@nixpkgs.nixlore.dev>
References: <330743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330743/commits/b959ca09fb9afa3e2966fb8ba21a6d36e21a1e19
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/it87/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/it87/default.nix b/pkgs/os-specific/linux/it87/default.nix
index aa51626986e7..7416507e4a9d 100644
--- a/pkgs/os-specific/linux/it87/default.nix
+++ b/pkgs/os-specific/linux/it87/default.nix
@@ -2,15 +2,15 @@
 
 stdenv.mkDerivation rec {
   name = "it87-${version}-${kernel.version}";
-  version = "unstable-2022-02-26";
+  version = "unstable-2024-06-09";
 
   # Original is no longer maintained.
   # This is the same upstream as the AUR uses.
   src = fetchFromGitHub {
     owner = "frankcrawford";
     repo = "it87";
-    rev = "c93d61adadecb009c92f3258cd3ff14a66efb193";
-    sha256 = "sha256-wVhs//iwZUUGRTk1DpV/SnA7NZ7cFyYbsUbtazlxb6Q=";
+    rev = "a82899557b4779b87d444a43caf126615e03bb4a";
+    hash = "sha256-aMMK3QoeXr6mPbo4SDXE8UuWc/oJ3lpgyK7wyEDKaEM=";
   };
 
   hardeningDisable = [ "pic" ];
