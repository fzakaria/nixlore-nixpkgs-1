From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustic: 0.8.1 -> 0.9.0
Date: Tue, 01 Oct 2024 13:00:29 +0000
Message-ID: <345699.patch.c07ebb4cd16a@nixpkgs.nixlore.dev>
In-Reply-To: <345699@nixpkgs.nixlore.dev>
References: <345699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345699/commits/c07ebb4cd16a94225d4c5019e3a1a61a74fa9b4e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rustic/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/rustic/package.nix b/pkgs/by-name/ru/rustic/package.nix
index 14f1c30ace13..3a5e6d48f680 100644
--- a/pkgs/by-name/ru/rustic/package.nix
+++ b/pkgs/by-name/ru/rustic/package.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "rustic";
-  version = "0.8.1";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "rustic-rs";
     repo = "rustic";
     rev = "refs/tags/v${version}";
-    hash = "sha256-SOXuQIdebzMHyO/r+0bvhZvdc09pNPiCXgYfzMoZUZo=";
+    hash = "sha256-2dwxPVc2foP3k3SmRvEQ9JP7M/QrNp5d3wvCtfIylf0=";
   };
 
-  cargoHash = "sha256-5tXaq/FPC3T+f1p4RtihQGgwAptcO58mOKQhiOpjacc=";
+  cargoHash = "sha256-eLDOqNSD/PDjkPJj58Wb/HtCWLRGWc28kyYIQUV8HHQ=";
 
   # At the time of writing, upstream defaults to "self-update", "tui", and "webdav".
   # "self-update" is a self-updater, which we don't want in nixpkgs.
