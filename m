From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] antsimulator: 3.1 -> 4.2
Date: Tue, 17 Dec 2024 21:28:43 +0000
Message-ID: <365999.patch.b88dbb0fe841@nixpkgs.nixlore.dev>
In-Reply-To: <365999@nixpkgs.nixlore.dev>
References: <365999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365999/commits/b88dbb0fe841dc6c61ba2d4225661acc59fd1ee9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/antsimulator/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/an/antsimulator/package.nix b/pkgs/by-name/an/antsimulator/package.nix
index 70cff6f016ec..ed95d551ff23 100644
--- a/pkgs/by-name/an/antsimulator/package.nix
+++ b/pkgs/by-name/an/antsimulator/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "antsimulator";
-  version = "3.1";
+  version = "4.2";
 
   src = fetchFromGitHub {
     owner = "johnBuffer";
     repo = "AntSimulator";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1KWoGbdjF8VI4th/ZjAzASgsLEuS3xiwObulzxQAppA=";
+    hash = "sha256-s3edG1NR0MoOMUkxDnaKWEYztlX8kCECcBHumxV9V8U=";
   };
 
   nativeBuildInputs = [ cmake ];
