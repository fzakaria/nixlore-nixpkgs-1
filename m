From: "Jost Alemann" <jost_alemann@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yt-dlp: 2025.1.26 -> 2025.2.19
Date: Wed, 19 Feb 2025 09:37:43 +0000
Message-ID: <383292.patch.5d7ab90d3e95@nixpkgs.nixlore.dev>
In-Reply-To: <383292@nixpkgs.nixlore.dev>
References: <383292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383292/commits/5d7ab90d3e9585499b4dd4081b6f79d937189c37
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/yt-dlp/yt-dlp/releases/tag/2025.02.19
Diff: https://github.com/yt-dlp/yt-dlp/compare/2025.01.26...2025.02.19
---
 pkgs/by-name/yt/yt-dlp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/yt/yt-dlp/package.nix b/pkgs/by-name/yt/yt-dlp/package.nix
index 3bcc39c4e495..baa38c319ea5 100644
--- a/pkgs/by-name/yt/yt-dlp/package.nix
+++ b/pkgs/by-name/yt/yt-dlp/package.nix
@@ -17,13 +17,13 @@ python3Packages.buildPythonApplication rec {
   # The websites yt-dlp deals with are a very moving target. That means that
   # downloads break constantly. Because of that, updates should always be backported
   # to the latest stable release.
-  version = "2025.1.26";
+  version = "2025.2.19";
   pyproject = true;
 
   src = fetchPypi {
     inherit version;
     pname = "yt_dlp";
-    hash = "sha256-HJc4JmkhrUPFaK0BrDNi+3x69Uknb77JK9cvFA2hYkA=";
+    hash = "sha256-8zynbfLk2zGIDy/kCNRPUFjZ8TUBWxPlBhDfvngkW+o=";
   };
 
   build-system = with python3Packages; [
