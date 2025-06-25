From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] msbuild-structured-log-viewer: 2.2.508 -> 2.3.13
Date: Wed, 25 Jun 2025 11:26:59 +0000
Message-ID: <419847.patch.74d67de12752@nixpkgs.nixlore.dev>
In-Reply-To: <419847@nixpkgs.nixlore.dev>
References: <419847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419847/commits/74d67de12752a82fd6bcd0767dbf188ace4a4449
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ms/msbuild-structured-log-viewer/deps.json   | 4 ++--
 pkgs/by-name/ms/msbuild-structured-log-viewer/package.nix | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ms/msbuild-structured-log-viewer/deps.json b/pkgs/by-name/ms/msbuild-structured-log-viewer/deps.json
index b15409a33258..5b700895855d 100644
--- a/pkgs/by-name/ms/msbuild-structured-log-viewer/deps.json
+++ b/pkgs/by-name/ms/msbuild-structured-log-viewer/deps.json
@@ -191,8 +191,8 @@
   },
   {
     "pname": "Nerdbank.GitVersioning",
-    "version": "3.6.141",
-    "hash": "sha256-i1pBJ12vlPmde6qSQK4PG2QLSpjaUCoY+odTi24R5XI="
+    "version": "3.7.115",
+    "hash": "sha256-sqn+i7vvBgBUtm7j82mH+SpApgI2hsmL5DYfLm1Z7gw="
   },
   {
     "pname": "NETStandard.Library",
diff --git a/pkgs/by-name/ms/msbuild-structured-log-viewer/package.nix b/pkgs/by-name/ms/msbuild-structured-log-viewer/package.nix
index 3e34465f5f87..ce65419bba71 100644
--- a/pkgs/by-name/ms/msbuild-structured-log-viewer/package.nix
+++ b/pkgs/by-name/ms/msbuild-structured-log-viewer/package.nix
@@ -14,13 +14,13 @@
 }:
 buildDotnetModule (finalAttrs: {
   pname = "msbuild-structured-log-viewer";
-  version = "2.2.508";
+  version = "2.3.13";
 
   src = fetchFromGitHub {
     owner = "KirillOsenkov";
     repo = "MSBuildStructuredLog";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-brQJd06IXrpoqCSZKZnhRnY7qZo955AFiXEy1S/dMjs=";
+    hash = "sha256-ABQaCnHWSN8NZEcoyxNFHIItRP/Zxa+tStHlQHyvX2w=";
   };
 
   dotnet-sdk = dotnetCorePackages.sdk_8_0;
