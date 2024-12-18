From: "Cole Helbling" <cole.e.helbling@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] age: 1.2.0 -> 1.2.1
Date: Wed, 18 Dec 2024 16:23:21 +0000
Message-ID: <366214.patch.62081051ec3d@nixpkgs.nixlore.dev>
In-Reply-To: <366214@nixpkgs.nixlore.dev>
References: <366214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366214/commits/62081051ec3d2bfe0314712946663386beda9bbb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/FiloSottile/age/releases/tag/v1.2.1

https://github.com/FiloSottile/age/security/advisories/GHSA-32gq-x56h-299c
(cherry picked from commit 1b3ab2b081aba627fe83bdd1d448263d591f08f0)
---
 pkgs/by-name/ag/age/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ag/age/package.nix b/pkgs/by-name/ag/age/package.nix
index c02c64538177..00cd7e4e24f3 100644
--- a/pkgs/by-name/ag/age/package.nix
+++ b/pkgs/by-name/ag/age/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule rec {
   pname = "age";
-  version = "1.2.0";
+  version = "1.2.1";
 
   src = fetchFromGitHub {
     owner = "FiloSottile";
     repo = "age";
     rev = "v${version}";
-    hash = "sha256-O0NKDPvr+6ZupakPIpnGgDcdfG3nWR1pvVE+3KkYurY=";
+    hash = "sha256-9ZJdrmqBj43zSvStt0r25wjSfnvitdx3GYtM3urHcaA=";
   };
 
-  vendorHash = "sha256-5We4OYoexzzSF1AkxuGCUwuYJ3Wra+T6mCcT4XYgzhU=";
+  vendorHash = "sha256-ilRLEV7qOBZbqzg2XQi4kt0JAb/1ftT4JmahYT0zSRU=";
 
   ldflags = [
     "-s"
