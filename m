From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fedifetcher: 7.1.14 -> 7.1.15
Date: Fri, 28 Feb 2025 19:06:05 +0000
Message-ID: <385870.patch.45101201b1c9@nixpkgs.nixlore.dev>
In-Reply-To: <385870@nixpkgs.nixlore.dev>
References: <385870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385870/commits/45101201b1c9945275851dd82f800468837a2fa0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 717325ed9c3c89fd561172ace3af6a41dc39d4b3)
---
 pkgs/by-name/fe/fedifetcher/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fe/fedifetcher/package.nix b/pkgs/by-name/fe/fedifetcher/package.nix
index d9d5fd4be5fe..0a0c16b34c23 100644
--- a/pkgs/by-name/fe/fedifetcher/package.nix
+++ b/pkgs/by-name/fe/fedifetcher/package.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "fedifetcher";
-  version = "7.1.14";
+  version = "7.1.15";
   format = "other";
 
   src = fetchFromGitHub {
     owner = "nanos";
     repo = "FediFetcher";
     tag = "v${version}";
-    hash = "sha256-SfR4CYVs2kLLguKCau+x5vy6ha48Zd43OJ+tsA6M9yg=";
+    hash = "sha256-WGJIp7YTgMA3nHlOjLHFF1XTwRuiOf1QJmlBgzgfkNY=";
   };
 
   propagatedBuildInputs = with python3.pkgs; [
@@ -48,7 +48,7 @@ python3.pkgs.buildPythonApplication rec {
       own Mastodon instance.
     '';
     homepage = "https://blog.thms.uk/fedifetcher";
-    changelog = "https://github.com/nanos/FediFetcher/releases/tag/v${version}";
+    changelog = "https://github.com/nanos/FediFetcher/releases/tag/${src.tag}";
     license = licenses.mit;
     maintainers = teams.c3d2.members;
     mainProgram = "fedifetcher";
