From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.meep: 1.30.0 -> 1.30.1
Date: Tue, 27 May 2025 03:58:12 +0000
Message-ID: <411287.patch.3f27ee2dacca@nixpkgs.nixlore.dev>
In-Reply-To: <411287@nixpkgs.nixlore.dev>
References: <411287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411287/commits/3f27ee2dacca9556cec7a24b9cb20a74cef1d531
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 802c794335c5de28f5b750100ba5235be001db02)
---
 pkgs/development/python-modules/meep/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/meep/default.nix b/pkgs/development/python-modules/meep/default.nix
index 3db5517dafeb..9e8fa1bafc82 100644
--- a/pkgs/development/python-modules/meep/default.nix
+++ b/pkgs/development/python-modules/meep/default.nix
@@ -35,13 +35,13 @@ assert !lapack.isILP64;
 
 buildPythonPackage rec {
   pname = "meep";
-  version = "1.30.0";
+  version = "1.30.1";
 
   src = fetchFromGitHub {
     owner = "NanoComp";
     repo = pname;
     tag = "v${version}";
-    hash = "sha256-9cQHvwUAeop5dRMVvedph+KQvTcmnkHdfqPQlSY280c=";
+    hash = "sha256-rXmOCkWm8SymhLiKNskSiS2bsHCmTlKMfLg5u3XniOk=";
   };
 
   format = "other";
