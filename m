From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencomposite: 0-unstable-2024-11-11 -> 0-unstable-2024-12-20
Date: Sat, 21 Dec 2024 15:41:47 +0000
Message-ID: <367136.patch.5e3f6c6c6983@nixpkgs.nixlore.dev>
In-Reply-To: <367136@nixpkgs.nixlore.dev>
References: <367136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367136/commits/5e3f6c6c69832f5e5ac8002f2fa6c60c666c9c13
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1d279ae07dffc4c477e9cfe2c28cb5d1e066ff9f)
---
 pkgs/by-name/op/opencomposite/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opencomposite/package.nix b/pkgs/by-name/op/opencomposite/package.nix
index 22c4883da058..1ba7112c922b 100644
--- a/pkgs/by-name/op/opencomposite/package.nix
+++ b/pkgs/by-name/op/opencomposite/package.nix
@@ -16,14 +16,14 @@
 
 stdenv.mkDerivation {
   pname = "opencomposite";
-  version = "0-unstable-2024-11-11";
+  version = "0-unstable-2024-12-20";
 
   src = fetchFromGitLab {
     owner = "znixian";
     repo = "OpenOVR";
-    rev = "34311dabf430d6051d7e97f6081842a5394d2a67";
+    rev = "b9069698f2ed420a5f1ae783c02b88fbde775fc2";
     fetchSubmodules = true;
-    hash = "sha256-sjgnai7RJemIXuviXhW6+L/zioz7UePaOUh3mVteGww=";
+    hash = "sha256-ow10yTvZyB5fLTwgxspjS/atxK1QTGcLJtkWpQgYaeQ=";
   };
 
   nativeBuildInputs = [ cmake ];
