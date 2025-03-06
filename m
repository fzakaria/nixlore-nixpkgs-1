From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] refine: 0.4.4 -> 0.5.0
Date: Thu, 06 Mar 2025 16:50:39 +0000
Message-ID: <387643.patch.6985510d9b0b@nixpkgs.nixlore.dev>
In-Reply-To: <387643@nixpkgs.nixlore.dev>
References: <387643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387643/commits/6985510d9b0bb932057e13f5f49252a02477ae45
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/refine/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/refine/package.nix b/pkgs/by-name/re/refine/package.nix
index ddac6eb30001..8abebf5734a0 100644
--- a/pkgs/by-name/re/refine/package.nix
+++ b/pkgs/by-name/re/refine/package.nix
@@ -34,7 +34,7 @@ in
 
 python3Packages.buildPythonApplication rec {
   pname = "refine";
-  version = "0.4.4";
+  version = "0.5.0";
   pyproject = false; # uses meson
 
   src = fetchFromGitLab {
@@ -42,7 +42,7 @@ python3Packages.buildPythonApplication rec {
     owner = "TheEvilSkeleton";
     repo = "Refine";
     tag = version;
-    hash = "sha256-39fbUJpNON0aALT/pb18/m9hStue4TxkrAsHymEpy5I=";
+    hash = "sha256-1kSSvNK/I7ixopO4vGkfmsFvTe6simHOAxq+paOxQf8=";
   };
 
   nativeBuildInputs = [
