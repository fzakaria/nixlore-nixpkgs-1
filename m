From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] sv-lang: unpin Boost
Date: Thu, 05 Dec 2024 15:39:52 +0000
Message-ID: <362112.patch.e45f423d2ec9@nixpkgs.nixlore.dev>
In-Reply-To: <362112@nixpkgs.nixlore.dev>
References: <362112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362112/commits/e45f423d2ec9c82bf94df77fbac1cf3631a93f7f
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sv/sv-lang/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sv/sv-lang/package.nix b/pkgs/by-name/sv/sv-lang/package.nix
index 2bc5059b8b80..87a4573cb6d8 100644
--- a/pkgs/by-name/sv/sv-lang/package.nix
+++ b/pkgs/by-name/sv/sv-lang/package.nix
@@ -1,7 +1,7 @@
 { lib
 , stdenv
 , fetchFromGitHub
-, boost182
+, boost
 , catch2_3
 , cmake
 , ninja
@@ -53,7 +53,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     unordered_dense
-    boost182
+    boost
     fmt_9
     # though only used in tests, cmake will complain its absence when configuring
     catch2_3
