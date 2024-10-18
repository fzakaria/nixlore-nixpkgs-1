From: "Mauricio Collares" <mauricio@collares.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sage: use jre8
Date: Fri, 18 Oct 2024 11:19:05 +0000
Message-ID: <349514.patch.14727d96ebe4@nixpkgs.nixlore.dev>
In-Reply-To: <349514@nixpkgs.nixlore.dev>
References: <349514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349514/commits/14727d96ebe499b6295a11adb5a0a50382dfef9f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/sage/sage-env.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/math/sage/sage-env.nix b/pkgs/applications/science/math/sage/sage-env.nix
index 1503d3a89957..2dffa14c6614 100644
--- a/pkgs/applications/science/math/sage/sage-env.nix
+++ b/pkgs/applications/science/math/sage/sage-env.nix
@@ -49,7 +49,7 @@
 , zlib
 , gsl
 , ntl
-, jdk
+, jre8
 , less
 }:
 
@@ -96,7 +96,7 @@ let
     ecm
     lcalc
     rubiks
-    jdk # only needed for `jmol` which may be replaced in the future
+    jre8 # only needed for `jmol` (https://sourceforge.net/p/jmol/mailman/message/58818762/), which will be optional in sage 10.5
     less # needed to prevent transient test errors until https://github.com/ipython/ipython/pull/11864 is resolved
   ]
   ));
