From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xcodes: 1.4.1 -> 1.5.0
Date: Fri, 04 Oct 2024 16:51:47 +0000
Message-ID: <346468.patch.faf6d685fd9a@nixpkgs.nixlore.dev>
In-Reply-To: <346468@nixpkgs.nixlore.dev>
References: <346468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346468/commits/faf6d685fd9a75f30799099f1519fda4d7ad8c4a
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/xcodes/default.nix                 | 4 ++--
 pkgs/development/tools/xcodes/generated/default.nix       | 4 ++--
 .../tools/xcodes/generated/workspace-state.json           | 8 ++++----
 3 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/tools/xcodes/default.nix b/pkgs/development/tools/xcodes/default.nix
index f2fe98c0d493..3b92959d2f44 100644
--- a/pkgs/development/tools/xcodes/default.nix
+++ b/pkgs/development/tools/xcodes/default.nix
@@ -15,13 +15,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "xcodes";
-  version = "1.4.1";
+  version = "1.5.0";
 
   src = fetchFromGitHub {
     owner = "XcodesOrg";
     repo = "xcodes";
     rev = finalAttrs.version;
-    hash = "sha256-ARrSQ9ozM90Yg7y4WdU7jjNQ64sXHuhxZh/iNJcFfY0=";
+    hash = "sha256-vksfvrx0TqtjcOHn38Ey3P6jIFYF4CbD3SVICVFINSU=";
   };
 
   nativeBuildInputs = [ swift swiftpm makeWrapper ];
diff --git a/pkgs/development/tools/xcodes/generated/default.nix b/pkgs/development/tools/xcodes/generated/default.nix
index 32ec081a9380..669a8e300026 100644
--- a/pkgs/development/tools/xcodes/generated/default.nix
+++ b/pkgs/development/tools/xcodes/generated/default.nix
@@ -5,9 +5,9 @@
     "data" = "1jf2y9dbg1qvxkkabdkihdnr1kmznq79h18j65a7iw1hljdp8hyg";
     "Foundation" = "0hcpc15v38l32qc2sh4gqj909b1f90knln9yz3mfiyf6xi7iy6q7";
     "KeychainAccess" = "0m57pq1vn5qarmlx5x4kfv0yzjylafl3ipih5p60zyfsx6k5b55l";
-    "LegibleError" = "08x5agha74chq1z5c7c5r2vasdk81pyl2k085miapd4l3jszz4fj";
+    "LegibleError" = "137hc96cqpiwsyybj2xawyfmqh7rmk1khqkiqp3616ql909mh99y";
     "Path.swift" = "05qk7kwb1254zwdxc3sjc3gprccnv9fwapmy5y6ygxjz8a6jfk83";
-    "PromiseKit" = "0vlkd4famjgbd4qs2ldi5aqg13nk77h7ddsdigyxxzgkwgxl076d";
+    "PromiseKit" = "19pkhk505pz03hqmv8h1lgm83iw5jha6j1v06fyzz0xar2ywv6vg";
     "Rainbow" = "0iv31azny668vpsjgmldgkgn9cp8i5h9rlc6w5bs8q63nwq19wb0";
     "swift-argument-parser" = "19b4pkcx4xf0iwg0nbr7wvkkbwl6h8sch848gid6l98728glmcw9";
     "SwiftSoup" = "14klizw8jhmxhxays1b1yh4bp0nbb3l4l1pj6sdnf0iqs0wladv8";
diff --git a/pkgs/development/tools/xcodes/generated/workspace-state.json b/pkgs/development/tools/xcodes/generated/workspace-state.json
index f13a3a54c6d4..cddcff170085 100644
--- a/pkgs/development/tools/xcodes/generated/workspace-state.json
+++ b/pkgs/development/tools/xcodes/generated/workspace-state.json
@@ -62,8 +62,8 @@
         },
         "state": {
           "checkoutState": {
-            "revision": "909e9bab3ded97350b28a5ab41dd745dd8aa9710",
-            "version": "1.0.4"
+            "revision": "bc596702d7ff618c3f90ba480eeb48b3e83a2fbe",
+            "version": "1.0.6"
           },
           "name": "sourceControlCheckout"
         },
@@ -96,8 +96,8 @@
         },
         "state": {
           "checkoutState": {
-            "revision": "1c296a8637838901d2b01e4c46875ee749506133",
-            "version": "6.8.5"
+            "revision": "8a98e31a47854d3180882c8068cc4d9381bf382d",
+            "version": "6.22.1"
           },
           "name": "sourceControlCheckout"
         },
