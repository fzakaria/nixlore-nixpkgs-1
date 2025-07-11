From: "balor" <me@balor.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] walker: 0.12.31 -> 0.12.33
Date: Fri, 11 Jul 2025 22:22:03 +0000
Message-ID: <424447.patch.7b4482a36aec@nixpkgs.nixlore.dev>
In-Reply-To: <424447@nixpkgs.nixlore.dev>
References: <424447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424447/commits/7b4482a36aec042ee73b1e3c5bff887f49a493b6
X-GitHub-Login: balor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/walker/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wa/walker/package.nix b/pkgs/by-name/wa/walker/package.nix
index 001a8d05779f..244f3da41433 100644
--- a/pkgs/by-name/wa/walker/package.nix
+++ b/pkgs/by-name/wa/walker/package.nix
@@ -14,13 +14,13 @@
 
 buildGoModule rec {
   pname = "walker";
-  version = "0.12.31";
+  version = "0.12.33";
 
   src = fetchFromGitHub {
     owner = "abenz1267";
     repo = "walker";
     rev = "v${version}";
-    hash = "sha256-G55itZe9xAlEq1x4IsE6Pm17t0c7A4obmOTRXjChs+o=";
+    hash = "sha256-ES6yTRoo4i1Z/qlA9ZdlmPhtpXfqCBSyNvsxQT34Z2s=";
   };
 
   vendorHash = "sha256-250HPwSkcT7pOulhqAtmuoWOJUakF0S1bpZ8FMsp7bU=";
