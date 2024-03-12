From: "Sven Mattsen" <sven@sven.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubectl-klock: 0.5.1 -> 0.6.0
Date: Tue, 12 Mar 2024 19:03:05 +0000
Message-ID: <295392.patch.e3917d856270@nixpkgs.nixlore.dev>
In-Reply-To: <295392@nixpkgs.nixlore.dev>
References: <295392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295392/commits/e3917d8562708c1a28362e814f90ec5279dec494
X-GitHub-Login: scm2342
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/applejag/kubectl-klock/compare/v0.5.1...v0.6.0

Changelog: https://github.com/applejag/kubectl-klock/releases/tag/v0.6.0
---
 .../networking/cluster/kubectl-klock/default.nix            | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/cluster/kubectl-klock/default.nix b/pkgs/applications/networking/cluster/kubectl-klock/default.nix
index 044e12837c9d..274cd7f2f9b8 100644
--- a/pkgs/applications/networking/cluster/kubectl-klock/default.nix
+++ b/pkgs/applications/networking/cluster/kubectl-klock/default.nix
@@ -2,7 +2,7 @@
 
 buildGoModule rec {
   pname = "kubectl-klock";
-  version = "0.5.1";
+  version = "0.6.0";
 
   nativeBuildInputs = [ makeWrapper ];
 
@@ -10,10 +10,10 @@ buildGoModule rec {
     owner = "applejag";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-q7Wq1mTjOB7tT66+LWIwwqltQcQSHD/VHLO7nCTZTQ0=";
+    hash = "sha256-Q52YN7IWMvUTtDY5Q0jW5EAyEEB4ebxotgor/HNz/Tg=";
   };
 
-  vendorHash = "sha256-3CJ/tmFFkmq6wHxbqk8u+GxxbSrUpB/JD5s/S7hegB8=";
+  vendorHash = "sha256-WiKfridBIKhd/UI0byYaCtMZ7FHAE6NBMLuKJe5SKV4=";
 
   postInstall = ''
     makeWrapper $out/bin/kubectl-klock $out/bin/kubectl_complete-klock --add-flags __complete
