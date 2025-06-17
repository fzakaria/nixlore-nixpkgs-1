From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] abseil-cpp: 20250127.1 -> 20250512.1
Date: Tue, 17 Jun 2025 16:29:55 +0000
Message-ID: <417600.patch.d3a1f2f9dead@nixpkgs.nixlore.dev>
In-Reply-To: <417600@nixpkgs.nixlore.dev>
References: <417600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417600/commits/d3a1f2f9deadc3ef0fafd68cfee0c6544ac6b844
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/abseil/abseil-cpp/compare/refs/tags/20250127.1...refs/tags/20250512.1

Changelog: https://github.com/abseil/abseil-cpp/releases/tag/20250512.1
---
 pkgs/by-name/ab/abseil-cpp_202501/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ab/abseil-cpp_202501/package.nix b/pkgs/by-name/ab/abseil-cpp_202501/package.nix
index 0e7be335f957..5ab286f3d012 100644
--- a/pkgs/by-name/ab/abseil-cpp_202501/package.nix
+++ b/pkgs/by-name/ab/abseil-cpp_202501/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "abseil-cpp";
-  version = "20250127.1";
+  version = "20250512.1";
 
   src = fetchFromGitHub {
     owner = "abseil";
     repo = "abseil-cpp";
     tag = finalAttrs.version;
-    hash = "sha256-QTywqQCkyGFpdbtDBvUwz9bGXxbJs/qoFKF6zYAZUmQ=";
+    hash = "sha256-eB7OqTO9Vwts9nYQ/Mdq0Ds4T1KgmmpYdzU09VPWOhk=";
   };
 
   cmakeFlags =
