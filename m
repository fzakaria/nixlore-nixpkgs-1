From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libvmi: 0.14.0-unstable-2024-08-06 -> 0.14.0-unstable-2024-09-04
Date: Mon, 16 Sep 2024 04:33:46 +0000
Message-ID: <342209.patch.67c153055962@nixpkgs.nixlore.dev>
In-Reply-To: <342209@nixpkgs.nixlore.dev>
References: <342209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342209/commits/67c153055962db5808c447f1ddaa37d0160ab178
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libvmi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libvmi/package.nix b/pkgs/by-name/li/libvmi/package.nix
index 4dc844bd802f..a4a5dfd19b4c 100644
--- a/pkgs/by-name/li/libvmi/package.nix
+++ b/pkgs/by-name/li/libvmi/package.nix
@@ -24,14 +24,14 @@
 
 let
   pname = "libvmi";
-  version = "0.14.0-unstable-2024-08-06";
+  version = "0.14.0-unstable-2024-09-04";
   libVersion = "0.0.15";
 
   src = fetchFromGitHub {
     owner = "libvmi";
     repo = "libvmi";
-    rev = "bdb9ffb8f1f70b425454bc41da2be353cc6cbf5c";
-    hash = "sha256-5K+9Qq5vGeYYy8kqWIeO25iNJoD/HvtyircH6odr/qA=";
+    rev = "033a0ec5468c29a93888385fd722798a2ca639b7";
+    hash = "sha256-NPcOqmTO4EligGsOTfyO6Bc1duyAoMuX85ICVIOWFE8=";
   };
 in
 
