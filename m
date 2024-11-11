From: "Chen" <i@cuichen.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lngen: unstable-2023-10-17 -> unstable-2024-10-22
Date: Mon, 11 Nov 2024 02:24:52 +0000
Message-ID: <355112.patch.9b4051c09872@nixpkgs.nixlore.dev>
In-Reply-To: <355112@nixpkgs.nixlore.dev>
References: <355112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355112/commits/9b4051c09872e12b0cd2a3aafdcefcc4f2e4dc8a
X-GitHub-Login: cu1ch3n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ln/lngen/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ln/lngen/package.nix b/pkgs/by-name/ln/lngen/package.nix
index d84e3556cd5e..690764ca99f4 100644
--- a/pkgs/by-name/ln/lngen/package.nix
+++ b/pkgs/by-name/ln/lngen/package.nix
@@ -5,12 +5,12 @@
 
 haskellPackages.mkDerivation {
   pname = "lngen";
-  version = "unstable-2023-10-17";
+  version = "unstable-2024-10-22";
   src = fetchFromGitHub {
     owner = "plclub";
     repo = "lngen";
-    rev = "c7645001404e0e2fec2c56f128e30079b5b3fac6";
-    hash = "sha256-2vUYHtl9yAadwdTtsjTI0klP+nRSYGXVpaSwD9EBTTI=";
+    rev = "c034c8d95264e6a5d490bc4096534ccd54f0d393";
+    hash = "sha256-XzcB/mNXure6aZRmwgUWGHSEaknrbP8Onk2CisVuhiw=";
   };
   isLibrary = true;
   isExecutable = true;
