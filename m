From: "Boosted-Bonobo" <243080157+Boosted-Bonobo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] boost193: 1.93.0-beta1 -> 1.93.0
Date: Sat, 12 Dec 2026 14:40:43 +0000
Message-ID: <601382.patch.3fcd32d08ddb@nixpkgs.nixlore.dev>
In-Reply-To: <601382@nixpkgs.nixlore.dev>
References: <601382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601382/commits/3fcd32d08ddbf772cf315fb6a120cb95b5af2109
X-GitHub-Login: Boosted-Bonobo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/boost/1.93.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/boost/1.93.nix b/pkgs/development/libraries/boost/1.93.nix
index edbdb56f5e25..1dc8d3c65097 100644
--- a/pkgs/development/libraries/boost/1.93.nix
+++ b/pkgs/development/libraries/boost/1.93.nix
@@ -7,10 +7,10 @@
 callPackage ./generic.nix (
   args
   // {
-    version = "1.93.0-beta1";
+    version = "1.93.0";
     src = fetchurl {
-      url = "https://archives.boost.io/beta/1.93.0.beta1/source/boost_1_93_0_b1.tar.bz2";
-      hash = "sha256-0ZURX0iM8aMGcKAFln8oqTNHHwAVHk7vN7Y+CF9gUo0=";
+      url = "https://archives.boost.io/release/1.93.0/source/boost_1_93_0.tar.bz2";
+      hash = "sha256-85ipJxw2PHprtR9Xc025Im3YqJviutZ5K6kGyeWw/rs=";
     };
   }
 )
