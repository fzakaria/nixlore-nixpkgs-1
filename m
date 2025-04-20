From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rc-9front: 0-unstable-2025-01-19 -> 0-unstable-2025-04-12
Date: Sun, 20 Apr 2025 03:51:22 +0000
Message-ID: <400247.patch.1a934f304c4f@nixpkgs.nixlore.dev>
In-Reply-To: <400247@nixpkgs.nixlore.dev>
References: <400247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400247/commits/1a934f304c4fc05c32173fa78751c72c0788f84e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rc/rc-9front/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rc/rc-9front/package.nix b/pkgs/by-name/rc/rc-9front/package.nix
index a88159cf72a6..df50742c1d5b 100644
--- a/pkgs/by-name/rc/rc-9front/package.nix
+++ b/pkgs/by-name/rc/rc-9front/package.nix
@@ -14,14 +14,14 @@
 
 stdenv.mkDerivation {
   pname = "rc-9front";
-  version = "0-unstable-2025-01-19";
+  version = "0-unstable-2025-04-12";
 
   src = fetchFrom9Front {
     domain = "shithub.us";
     owner = "cinap_lenrek";
     repo = "rc";
-    rev = "a827beee910cb143f916cf3657c45c29d904800c";
-    hash = "sha256-FPHKGuJn1xs6yex64knplr6hteFy2xVsUOAgMxQbGXs=";
+    rev = "ab2af6895d0e66aa9e5a94f77c2ba132c08f28d8";
+    hash = "sha256-hpBZsZ+I2dS79bS6lkXOgx+KPri7vQftTLwuPEnomhc=";
   };
 
   strictDeps = true;
