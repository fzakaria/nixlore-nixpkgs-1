From: "Brenton Horne" <brentonhorne77@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_whitesur-icon-theme:_2024-09-07=E2=86=922025-02-10?=
Date: Mon, 10 Feb 2025 22:08:43 +0000
Message-ID: <381005.patch.1a87ca7b159d@nixpkgs.nixlore.dev>
In-Reply-To: <381005@nixpkgs.nixlore.dev>
References: <381005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381005/commits/1a87ca7b159dcfb984256e9270a9812704b74964
X-GitHub-Login: fusion809
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updating to 2025-02-10, partly just because it's the latest release, but also partly because 2024-09-07 is broken on the unstable branch of NixOS due to broken symlinks.
---
 pkgs/by-name/wh/whitesur-icon-theme/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wh/whitesur-icon-theme/package.nix b/pkgs/by-name/wh/whitesur-icon-theme/package.nix
index 4eae52fabac3..033b2f8739ca 100644
--- a/pkgs/by-name/wh/whitesur-icon-theme/package.nix
+++ b/pkgs/by-name/wh/whitesur-icon-theme/package.nix
@@ -32,13 +32,13 @@ lib.checkListOfEnum "${pname}: theme variants"
   stdenvNoCC.mkDerivation
   rec {
     inherit pname;
-    version = "2024-09-07";
+    version = "2025-02-10";
 
     src = fetchFromGitHub {
       owner = "vinceliuice";
       repo = pname;
-      rev = version;
-      hash = "sha256-/cW/ymT9MjB07Sw7ifpr6x8oaaeI4PSyaOdLci7AncY=";
+      rev = "v${version}";
+      hash = "sha256-spTmS9Cn/HAnbgf6HppwME63cxWEbcKwWYMMj8ajFyY=";
     };
 
     nativeBuildInputs = [
