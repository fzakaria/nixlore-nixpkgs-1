From: "A1ca7raz" <7345998+A1ca7raz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kwin-dynamic-workspaces: 1.0.1 -> 2.0
Date: Sun, 25 Feb 2024 16:43:41 +0000
Message-ID: <291388.patch.eeb5da2649da@nixpkgs.nixlore.dev>
In-Reply-To: <291388@nixpkgs.nixlore.dev>
References: <291388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291388/commits/eeb5da2649da8b6d2ff9a686f98aab352878b4c5
X-GitHub-Login: A1ca7raz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plasma-5/3rdparty/kwin/scripts/dynamic-workspaces.nix     | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/plasma-5/3rdparty/kwin/scripts/dynamic-workspaces.nix b/pkgs/desktops/plasma-5/3rdparty/kwin/scripts/dynamic-workspaces.nix
index 2e9864cb1da3..85c83d9d818d 100644
--- a/pkgs/desktops/plasma-5/3rdparty/kwin/scripts/dynamic-workspaces.nix
+++ b/pkgs/desktops/plasma-5/3rdparty/kwin/scripts/dynamic-workspaces.nix
@@ -9,13 +9,13 @@
 
 mkDerivation rec {
   pname = "dynamic_workspaces";
-  version = "1.0.1";
+  version = "2.0";
 
   src = fetchFromGitHub {
     owner = "d86leader";
     repo = pname;
     rev = "v${version}";
-    sha256 = "1mnwh489i6l8z9s5a1zl7zybkw76pp9fdmmis41mym7r4wz4iznm";
+    sha256 = "sha256-qYoWUj41tx/cwP6yCAORuwIan9Z5NDRU6DK1leWHcIw=";
   };
 
   buildInputs = [
