From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] libfprint: 1.94.6 -> 1.94.8
Date: Wed, 25 Sep 2024 08:12:24 +0000
Message-ID: <344384.patch.aec7ee7bc385@nixpkgs.nixlore.dev>
In-Reply-To: <344384@nixpkgs.nixlore.dev>
References: <344384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344384/commits/aec7ee7bc385a027ba656a357c20a6c5dad1850d
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libfprint/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libfprint/package.nix b/pkgs/by-name/li/libfprint/package.nix
index 9ab0f0ebb4a1..29e6ef700af2 100644
--- a/pkgs/by-name/li/libfprint/package.nix
+++ b/pkgs/by-name/li/libfprint/package.nix
@@ -20,7 +20,7 @@
 
 stdenv.mkDerivation (finalAttrs:{
   pname = "libfprint";
-  version = "1.94.6";
+  version = "1.94.8";
   outputs = [
     "out"
     "devdoc"
@@ -29,9 +29,9 @@ stdenv.mkDerivation (finalAttrs:{
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
     owner = "libfprint";
-    repo = pname;
+    repo = "libfprint";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-lDnAXWukBZSo8X6UEVR2nOMeVUi/ahnJgx2cP+vykZ8=";
+    hash = "sha256-PZr4ZeVnuCKYfI8CKvRqBwalxsz9Ka17kSuLflwl7mE=";
   };
 
   postPatch = ''
