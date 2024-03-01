From: "elythh" <gwenchlan@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] liquidsoap-prettier: init at 1.0.0
Date: Fri, 01 Mar 2024 21:30:50 +0000
Message-ID: <292664.patch.360a65cb093d@nixpkgs.nixlore.dev>
In-Reply-To: <292664@nixpkgs.nixlore.dev>
References: <292664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292664/commits/360a65cb093dad72cfd24fd88264f154ea0d100a
X-GitHub-Login: elythh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/node-packages/node-packages.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
index b4e6477be9d3..310c3b2e4817 100644
--- a/pkgs/development/node-packages/node-packages.nix
+++ b/pkgs/development/node-packages/node-packages.nix
@@ -35917,6 +35917,16 @@ let
         sha512 = "ygPCgYyiFKQNyRi/CK3s3U5RimosBtrIq7TaMYK5ek93mUl9CZ6xxqw2T+1G4kVc9dAmwI71bWLQNKRToV8SsQ==";
       };
     };
+    "liquidsoap-prettier" = {
+      name = "liquidsoap-prettier";
+      packageName = "liquidsoap-prettier";
+      version = "1.0.0";
+      src = fetchgit {
+        url = "https://github.com/savonet/liquidsoap-prettier";
+        rev = "dbb495aa7b1f1632b6528e976e6a926372339211";
+        sha256 = "0khwa7scmrznd9dllcjjyprjvajgz614q6lbfi4y1l795xjjqg4g";
+      };
+    };
     "listenercount-1.0.1" = {
       name = "listenercount";
       packageName = "listenercount";
