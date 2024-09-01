From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] twitch-dl: 2.8.1 -> 2.8.2
Date: Sun, 01 Sep 2024 14:18:51 +0000
Message-ID: <338817.patch.f1536a8d357d@nixpkgs.nixlore.dev>
In-Reply-To: <338817@nixpkgs.nixlore.dev>
References: <338817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338817/commits/f1536a8d357d368286cd470c682810220b65ab75
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ihabunek/twitch-dl/compare/refs/tags/2.8.1...2.8.2

Changelog: https://github.com/ihabunek/twitch-dl/blob/refs/tags/2.8.2/CHANGELOG.md
---
 pkgs/by-name/tw/twitch-dl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tw/twitch-dl/package.nix b/pkgs/by-name/tw/twitch-dl/package.nix
index 7a94dbb77cd9..7da567ffd4ac 100644
--- a/pkgs/by-name/tw/twitch-dl/package.nix
+++ b/pkgs/by-name/tw/twitch-dl/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "twitch-dl";
-  version = "2.8.1";
+  version = "2.8.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ihabunek";
     repo = "twitch-dl";
     rev = "refs/tags/${version}";
-    hash = "sha256-DPIyO4AXaGCaQ/lXOBcx8lMo5L/UCt1IKu1YqIjDK1s=";
+    hash = "sha256-9isWxY87ppFPIA6hjyuuCqKxt7Io4h8PUhIs+SPSBvA=";
   };
 
   pythonRelaxDeps = [
