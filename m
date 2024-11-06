From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openvdb: fix incorrect license
Date: Wed, 06 Nov 2024 15:40:48 +0000
Message-ID: <354039.patch.1c2c7e4b76c3@nixpkgs.nixlore.dev>
In-Reply-To: <354039@nixpkgs.nixlore.dev>
References: <354039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354039/commits/1c2c7e4b76c395fdcc237faf5d2633b22766b03e
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since v12.0.0, OpenVDB is licensed under ASL 2.0; see
https://www.openvdb.org/documentation/doxygen/changes.html#v12_0_0_changes

Missing change from 633b86fab657dcd4715a1b08be9268a826cbe8d0.
---
 pkgs/development/libraries/openvdb/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/openvdb/default.nix b/pkgs/development/libraries/openvdb/default.nix
index 8b041692e1b5..d7718eb1eee4 100644
--- a/pkgs/development/libraries/openvdb/default.nix
+++ b/pkgs/development/libraries/openvdb/default.nix
@@ -37,6 +37,6 @@ stdenv.mkDerivation rec
     homepage = "https://www.openvdb.org";
     maintainers = [ maintainers.guibou ];
     platforms = platforms.unix;
-    license = licenses.mpl20;
+    license = licenses.asl20;
   };
 }
