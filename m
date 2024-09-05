From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nile: 1.1.1-unstable-2024-08-07 -> 1.1.1-unstable-2024-09-05
Date: Thu, 05 Sep 2024 23:24:22 +0000
Message-ID: <339929.patch.3d78efe42894@nixpkgs.nixlore.dev>
In-Reply-To: <339929@nixpkgs.nixlore.dev>
References: <339929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339929/commits/3d78efe428947e7c807547674957e7529fd6f0a4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/nile/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/nile/default.nix b/pkgs/games/nile/default.nix
index ae368b696e60..d5c64f8a696b 100644
--- a/pkgs/games/nile/default.nix
+++ b/pkgs/games/nile/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonApplication rec {
   pname = "nile";
-  version = "1.1.1-unstable-2024-08-07";
+  version = "1.1.1-unstable-2024-09-05";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "imLinguin";
     repo = "nile";
-    rev = "9ce614f82a550a714ae55c4365658dba7bb1bb15";
-    hash = "sha256-7EzU8aUYiYe1eXFs6nE1qchlMzIKh2U09uIGmiN32xM=";
+    rev = "aefa5dd9c3a5146669da22317c8e0e3c12665f64";
+    hash = "sha256-wZdiUJH4sGYJqJ7Ssjl+30MiUbXupLzbSpiOU1M/3Fg=";
   };
 
   disabled = pythonOlder "3.8";
