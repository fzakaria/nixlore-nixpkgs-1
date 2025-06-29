From: "Daniel Cox" <63171098+dan-kc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] remove unnecessary definition
Date: Sun, 29 Jun 2025 18:41:05 +0000
Message-ID: <421084.patch.e8b66b8e954f@nixpkgs.nixlore.dev>
In-Reply-To: <421084@nixpkgs.nixlore.dev>
References: <421084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421084/commits/e8b66b8e954fce2ba3b2040c51bae26fec696c0e
X-GitHub-Login: dan-kc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7b6928681ce1..b20f87db9d05 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4474,8 +4474,6 @@ with pkgs;
 
   subzerod = with python3Packages; toPythonApplication subzerod;
 
-  sunsama = callPackage ../by-name/su/sunsama/package.nix { };
-
   system-config-printer = callPackage ../tools/misc/system-config-printer {
     autoreconfHook = buildPackages.autoreconfHook269;
     libxml2 = libxml2Python;
