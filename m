From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rc-9front: 0-unstable-2022-11-01 -> 0-unstable-2025-01-19
Date: Mon, 27 Jan 2025 23:07:07 +0000
Message-ID: <377432.patch.5d8455982373@nixpkgs.nixlore.dev>
In-Reply-To: <377432@nixpkgs.nixlore.dev>
References: <377432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377432/commits/5d8455982373697ca3ef963f78a01763a9cbb2e2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rc/rc-9front/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rc/rc-9front/package.nix b/pkgs/by-name/rc/rc-9front/package.nix
index 9b921013babd..a88159cf72a6 100644
--- a/pkgs/by-name/rc/rc-9front/package.nix
+++ b/pkgs/by-name/rc/rc-9front/package.nix
@@ -14,14 +14,14 @@
 
 stdenv.mkDerivation {
   pname = "rc-9front";
-  version = "0-unstable-2022-11-01";
+  version = "0-unstable-2025-01-19";
 
   src = fetchFrom9Front {
     domain = "shithub.us";
     owner = "cinap_lenrek";
     repo = "rc";
-    rev = "69041639483e16392e3013491fcb382efd2b9374";
-    hash = "sha256-xc+EfC4bc9ZA97jCQ6CGCzeLGf+Hx3/syl090/x4ew4=";
+    rev = "a827beee910cb143f916cf3657c45c29d904800c";
+    hash = "sha256-FPHKGuJn1xs6yex64knplr6hteFy2xVsUOAgMxQbGXs=";
   };
 
   strictDeps = true;
