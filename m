From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libresplit: 0.3.0 -> 0.3.2
Date: Wed, 04 Nov 2026 22:27:19 +0000
Message-ID: <583347.patch.6cbe0b9ca0d2@nixpkgs.nixlore.dev>
In-Reply-To: <583347@nixpkgs.nixlore.dev>
References: <583347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583347/commits/6cbe0b9ca0d2cb0d959c0975b1462346102f547a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261104222719.n1h002C0ETBuLoeoJ0jFr8wXlpDQl7dT_mNLD513e_w@z>

---
 pkgs/by-name/li/libresplit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libresplit/package.nix b/pkgs/by-name/li/libresplit/package.nix
index 3b027710a7cb..1f9c99b8f7ba 100644
--- a/pkgs/by-name/li/libresplit/package.nix
+++ b/pkgs/by-name/li/libresplit/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libresplit";
-  version = "0.3.0";
+  version = "0.3.2";
 
   src = fetchFromGitHub {
     owner = "LibreSplit";
     repo = "LibreSplit";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OgEWqVD/uXIKIM/OH63EyWIn1lJvPhr2xEgJNOBvGRc=";
+    hash = "sha256-JQrfeojxlcJ2AiWRX/xuXPDpRUGAA/j1Xb5nRFscmkg=";
   };
 
   nativeBuildInputs = [
