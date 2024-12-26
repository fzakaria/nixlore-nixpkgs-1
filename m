From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] repren: 1.0.1 -> 1.0.2
Date: Thu, 26 Dec 2024 23:57:45 +0000
Message-ID: <368441.patch.2d74deb1409a@nixpkgs.nixlore.dev>
In-Reply-To: <368441@nixpkgs.nixlore.dev>
References: <368441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368441/commits/2d74deb1409a28a20ad2a585cbce032fc04cfd53
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/repren/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/repren/package.nix b/pkgs/by-name/re/repren/package.nix
index 08001520d047..ecd2ef8cd4f0 100644
--- a/pkgs/by-name/re/repren/package.nix
+++ b/pkgs/by-name/re/repren/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "repren";
-  version = "1.0.1";
+  version = "1.0.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jlevy";
     repo = "repren";
-    rev = "refs/tags/${version}";
-    hash = "sha256-X1+WIfa75KLhulAF5blnwbyXjFtZTwkM0nAqAvxwW5A=";
+    tag = version;
+    hash = "sha256-UqJC19EvhQsLlecPwy6ixkvQTi/6w6RLI5DTeNzVIqE=";
   };
 
   build-system = with python3Packages; [
