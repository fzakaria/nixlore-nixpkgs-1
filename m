From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/2]_telescope:_0.10.1_=E2=86=92_0.11?=
Date: Sun, 11 May 2025 06:30:25 +0000
Message-ID: <406082.patch.4a9ddcc498c3@nixpkgs.nixlore.dev>
In-Reply-To: <406082@nixpkgs.nixlore.dev>
References: <406082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406082/commits/4a9ddcc498c36f94dac1402585adf063e27f5a96
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/telescope/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/telescope/package.nix b/pkgs/by-name/te/telescope/package.nix
index 5b1e417f0c5b..0bbbfcce9fe7 100644
--- a/pkgs/by-name/te/telescope/package.nix
+++ b/pkgs/by-name/te/telescope/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation rec {
   pname = "telescope";
-  version = "0.10.1";
+  version = "0.11";
 
   src = fetchFromGitHub {
     owner = "omar-polo";
     repo = "telescope";
     rev = version;
-    hash = "sha256-MVZ/pvDAETacQiEMEXM0gYM20LXqNiHtMfFGqS1vipY=";
+    hash = "sha256-GKeUXa4RKYkoywrCrpenfLt10Rdj9L0xYI3tf2hFAbk=";
   };
 
   postPatch = ''
