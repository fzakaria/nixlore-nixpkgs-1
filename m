From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencomposite: 0-unstable-2024-12-20 -> 0-unstable-2024-12-26
Date: Tue, 31 Dec 2024 08:21:52 +0000
Message-ID: <369597.patch.02d3af852d2e@nixpkgs.nixlore.dev>
In-Reply-To: <369597@nixpkgs.nixlore.dev>
References: <369597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369597/commits/02d3af852d2e679783256afb3609823a3155f822
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4add44475ab1077805182a06391f4ed77baf34aa)
---
 pkgs/by-name/op/opencomposite/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opencomposite/package.nix b/pkgs/by-name/op/opencomposite/package.nix
index 1ba7112c922b..661b0025359a 100644
--- a/pkgs/by-name/op/opencomposite/package.nix
+++ b/pkgs/by-name/op/opencomposite/package.nix
@@ -16,14 +16,14 @@
 
 stdenv.mkDerivation {
   pname = "opencomposite";
-  version = "0-unstable-2024-12-20";
+  version = "0-unstable-2024-12-26";
 
   src = fetchFromGitLab {
     owner = "znixian";
     repo = "OpenOVR";
-    rev = "b9069698f2ed420a5f1ae783c02b88fbde775fc2";
+    rev = "effe0a8783937c5a3cfe7a72cf6f81152150b6cb";
     fetchSubmodules = true;
-    hash = "sha256-ow10yTvZyB5fLTwgxspjS/atxK1QTGcLJtkWpQgYaeQ=";
+    hash = "sha256-SV8E+4qu5J7MueHmdsdTDKNx4CH085fidgIJyewj8RQ=";
   };
 
   nativeBuildInputs = [ cmake ];
