From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nbxplorer: 2.6.25 -> 2.6.26
Date: Sat, 12 Dec 2026 05:09:02 +0000
Message-ID: <601169.patch.ee3a8e452594@nixpkgs.nixlore.dev>
In-Reply-To: <601169@nixpkgs.nixlore.dev>
References: <601169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601169/commits/ee3a8e452594f9913df2ec9c5cec412265f330d7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nb/nbxplorer/deps.json   | 8 ++++----
 pkgs/by-name/nb/nbxplorer/package.nix | 4 ++--
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/nb/nbxplorer/deps.json b/pkgs/by-name/nb/nbxplorer/deps.json
index 6174b31f40e0..dd27c7756eec 100644
--- a/pkgs/by-name/nb/nbxplorer/deps.json
+++ b/pkgs/by-name/nb/nbxplorer/deps.json
@@ -31,13 +31,13 @@
   },
   {
     "pname": "NBitcoin",
-    "version": "10.0.24",
-    "hash": "sha256-H589BWOjDBUzgbevP1e6Nix1mEHUMlg0StgWJgk6WYk="
+    "version": "10.0.25",
+    "hash": "sha256-b26WKhB4ZN9zkaZXkDhJD69NJac2hJZcrRFbdMh48rA="
   },
   {
     "pname": "NBitcoin.Altcoins",
-    "version": "6.0.14",
-    "hash": "sha256-ASVl9FCxBJbXq6Da7Km156Swrojv+aV5aGDTxtA+pS4="
+    "version": "6.0.15",
+    "hash": "sha256-YnfGqbzFjPw+WZWK99oSKG6JbAiBqezv3c1ZUOAtQPg="
   },
   {
     "pname": "NETStandard.Library.Ref",
diff --git a/pkgs/by-name/nb/nbxplorer/package.nix b/pkgs/by-name/nb/nbxplorer/package.nix
index af4758f8be29..926e65fab71a 100644
--- a/pkgs/by-name/nb/nbxplorer/package.nix
+++ b/pkgs/by-name/nb/nbxplorer/package.nix
@@ -7,13 +7,13 @@
 
 buildDotnetModule rec {
   pname = "nbxplorer";
-  version = "2.6.25";
+  version = "2.6.26";
 
   src = fetchFromGitHub {
     owner = "btcpayserver";
     repo = "NBXplorer";
     tag = "v${version}";
-    hash = "sha256-lAd9eYaL1+7FBulpxGwsacY/6ntOnlSnOzbnXzfpix8=";
+    hash = "sha256-lEgwVeEWtL7MD7FroHVAUPMzUPCHUEmh92e7kQkV6uA=";
   };
 
   projectFile = "NBXplorer/NBXplorer.csproj";
