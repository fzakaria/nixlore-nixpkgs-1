From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] qdiskinfo: 0.3 -> 0.3-unstable-2025-05-08
Date: Thu, 15 May 2025 11:19:38 +0000
Message-ID: <407327.patch.959ae027540f@nixpkgs.nixlore.dev>
In-Reply-To: <407327@nixpkgs.nixlore.dev>
References: <407327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407327/commits/959ae027540fbc07d52f70af1680b7a79a7aa92a
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qd/qdiskinfo/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/qd/qdiskinfo/package.nix b/pkgs/by-name/qd/qdiskinfo/package.nix
index 51a853f696d8..41b65f3a8d24 100644
--- a/pkgs/by-name/qd/qdiskinfo/package.nix
+++ b/pkgs/by-name/qd/qdiskinfo/package.nix
@@ -33,15 +33,15 @@ assert
     && themeBundle' ? rightCharacter
   );
 
-stdenv.mkDerivation (finalAttrs: {
+stdenv.mkDerivation {
   pname = "qdiskinfo";
-  version = "0.3";
+  version = "0.3-unstable-2025-05-08";
 
   src = fetchFromGitHub {
     owner = "edisionnano";
     repo = "QDiskInfo";
-    tag = finalAttrs.version;
-    hash = "sha256-0zF3Nc5K8+K68HOSy30ieYvYP9/oSkTe0+cp0hVo9Gs=";
+    rev = "3416cc7ac19b25bb78eab135cf5e0b281e506de0";
+    hash = "sha256-loL6fzOSoZyCmrs7joHQCsCStLGgKxmMuqFmtADWTW0=";
   };
 
   nativeBuildInputs = [
@@ -116,4 +116,4 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.linux;
     mainProgram = "QDiskInfo";
   };
-})
+}
