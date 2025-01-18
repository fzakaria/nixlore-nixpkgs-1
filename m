From: "Schweber" <64630479+Schweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hdrop: 0.7.2 -> 0.7.3
Date: Sat, 18 Jan 2025 16:47:26 +0000
Message-ID: <374847.patch.da3a6456a47b@nixpkgs.nixlore.dev>
In-Reply-To: <374847@nixpkgs.nixlore.dev>
References: <374847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374847/commits/da3a6456a47ba115cbf371818d67822a8b9980a5
X-GitHub-Login: Schweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hd/hdrop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hd/hdrop/package.nix b/pkgs/by-name/hd/hdrop/package.nix
index 57287dd46093..4c1360184bb0 100644
--- a/pkgs/by-name/hd/hdrop/package.nix
+++ b/pkgs/by-name/hd/hdrop/package.nix
@@ -15,13 +15,13 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "hdrop";
-  version = "0.7.2";
+  version = "0.7.3";
 
   src = fetchFromGitHub {
     owner = "Schweber";
     repo = "hdrop";
     rev = "v${version}";
-    hash = "sha256-XpC/LLqB5EwvI2MwnR2x142UtG5WEt5Wwbhx6gdNJ68=";
+    hash = "sha256-OX9kjGGdIvsaaGwNq7IbyD5B7AmlH1wHiR6P4uIOdi8=";
   };
 
   nativeBuildInputs = [
