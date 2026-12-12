From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zeroclaw: 0.8.7 -> 0.9.0
Date: Sat, 12 Dec 2026 07:37:35 +0000
Message-ID: <601187.patch.1200e73e0bc8@nixpkgs.nixlore.dev>
In-Reply-To: <601187@nixpkgs.nixlore.dev>
References: <601187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601187/commits/1200e73e0bc825e7a9350bb025f7e6bca6df481e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212073735.u6p6l9_bTDew1tNwsCZEH5ahsSLn_7Iixbi4wqLrN_o@z>

---
 pkgs/by-name/ze/zeroclaw/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ze/zeroclaw/package.nix b/pkgs/by-name/ze/zeroclaw/package.nix
index 7472307d374c..5c3665407dd8 100644
--- a/pkgs/by-name/ze/zeroclaw/package.nix
+++ b/pkgs/by-name/ze/zeroclaw/package.nix
@@ -23,16 +23,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "zeroclaw";
-  version = "0.8.7";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "zeroclaw-labs";
     repo = "zeroclaw";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ntONOqywlcJXLO4/v+212xUn637ipnw7Fi1ejfpstNo=";
+    hash = "sha256-h5x5+ubEHLS6//Fge30wp2b+MBXSasXC/YNS3uk05bM=";
   };
 
-  cargoHash = "sha256-FY77N8KhBmfm9IwNvpb6G49gj4f8lqGKlb91i6CfeqA=";
+  cargoHash = "sha256-w0g8THP4Dg59dMPMVeK3hTQciZ2+1ldRZ8bBmFAIr9I=";
 
   # zerocode is a separate workspace member and expects the daemon beside it.
   cargoBuildFlags = [
