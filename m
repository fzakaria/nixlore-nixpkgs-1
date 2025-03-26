From: "Jost Alemann" <jost_alemann@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yt-dlp: 2025.03.25 -> 2025.03.26
Date: Wed, 26 Mar 2025 07:55:52 +0000
Message-ID: <393323.patch.4aaf95d9d33f@nixpkgs.nixlore.dev>
In-Reply-To: <393323@nixpkgs.nixlore.dev>
References: <393323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393323/commits/4aaf95d9d33fca3a3ebf628d20590f7217dff6a3
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/yt-dlp/yt-dlp/releases/tag/2025.03.26
Diff: https://github.com/yt-dlp/yt-dlp/compare/2025.03.25...2025.03.26
---
 pkgs/by-name/yt/yt-dlp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/yt/yt-dlp/package.nix b/pkgs/by-name/yt/yt-dlp/package.nix
index 05c0bc68b689..103118fe43a3 100644
--- a/pkgs/by-name/yt/yt-dlp/package.nix
+++ b/pkgs/by-name/yt/yt-dlp/package.nix
@@ -17,13 +17,13 @@ python3Packages.buildPythonApplication rec {
   # The websites yt-dlp deals with are a very moving target. That means that
   # downloads break constantly. Because of that, updates should always be backported
   # to the latest stable release.
-  version = "2025.3.25";
+  version = "2025.3.26";
   pyproject = true;
 
   src = fetchPypi {
     inherit version;
     pname = "yt_dlp";
-    hash = "sha256-x/QlFvnfMdrvU8yiWQI5QBzzHbfE6spnZnz9gvLgric=";
+    hash = "sha256-R0Vhcrx6iNuhxRn+QtgAh6j1MMA9LL8k4GCkH48fbss=";
   };
 
   build-system = with python3Packages; [
