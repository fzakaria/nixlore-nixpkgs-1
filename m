From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ytdl-sub: 2025.06.27 -> 2025.07.04
Date: Sat, 05 Jul 2025 05:47:42 +0000
Message-ID: <422614.patch.6c2e6964fbc0@nixpkgs.nixlore.dev>
In-Reply-To: <422614@nixpkgs.nixlore.dev>
References: <422614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422614/commits/6c2e6964fbc078cc32c4d42cd2ad7b6f97ec928e
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/jmbannon/ytdl-sub/releases/tag/2025.07.04
Diff: https://github.com/jmbannon/ytdl-sub/compare/2025.06.27...2025.07.04
(cherry picked from commit 82d3b713efcc1690393454b7984d967d39b58a11)
---
 pkgs/by-name/yt/ytdl-sub/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/yt/ytdl-sub/package.nix b/pkgs/by-name/yt/ytdl-sub/package.nix
index 4fc9d28bdea4..1332029d60ea 100644
--- a/pkgs/by-name/yt/ytdl-sub/package.nix
+++ b/pkgs/by-name/yt/ytdl-sub/package.nix
@@ -8,14 +8,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "ytdl-sub";
-  version = "2025.06.27";
+  version = "2025.07.04";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jmbannon";
     repo = "ytdl-sub";
     tag = version;
-    hash = "sha256-Ub5ITm30hZHWSMKFD7TX4z1GBQ0fU+cMqWRt2AVbGoI=";
+    hash = "sha256-aVI/OY1Dh5LvbDyg+GuWBz2e6oUgTzErqfnow22v8CI=";
   };
 
   postPatch = ''
