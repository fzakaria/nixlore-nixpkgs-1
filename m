From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] skeditor: 2.8.3 -> 2.8.5
Date: Sun, 02 Feb 2025 08:24:25 +0000
Message-ID: <378754.patch.c97e9a5bd668@nixpkgs.nixlore.dev>
In-Reply-To: <378754@nixpkgs.nixlore.dev>
References: <378754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378754/commits/c97e9a5bd668f71e0b69db34a92ff618ace68e78
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sk/skeditor/nuget-deps.json | 16 ++++++++--------
 pkgs/by-name/sk/skeditor/package.nix     |  4 ++--
 2 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/sk/skeditor/nuget-deps.json b/pkgs/by-name/sk/skeditor/nuget-deps.json
index ebddeadcbee0..c8b40dc5ba61 100644
--- a/pkgs/by-name/sk/skeditor/nuget-deps.json
+++ b/pkgs/by-name/sk/skeditor/nuget-deps.json
@@ -201,18 +201,18 @@
   },
   {
     "pname": "FluentIcons.Avalonia",
-    "version": "1.1.266",
-    "hash": "sha256-Jb0PcacBWTVC1BhiqK9SJRbmeaQJcqY4wY4oHtKMpQo="
+    "version": "1.1.271",
+    "hash": "sha256-TCswtCSLAskSyxQcRglZsNN8y5ZJDJLCRPv6nWLkB3w="
   },
   {
     "pname": "FluentIcons.Avalonia.Fluent",
-    "version": "1.1.266",
-    "hash": "sha256-H/alh+K0X4fHSnbmYNczFCLEqiUkSuvyBsbwroJf8lA="
+    "version": "1.1.271",
+    "hash": "sha256-S+52KCyNhV/kLY6DJAQWrN+Wxi3xQ8ARWDCfak+y2tw="
   },
   {
     "pname": "FluentIcons.Common",
-    "version": "1.1.266",
-    "hash": "sha256-YcmvpwwXXrVue6gyc4R2FOs2RGQfS74gFB3PjnBV5A4="
+    "version": "1.1.271",
+    "hash": "sha256-A1SufiopAAHu92eRJVamq7zcff9Nd4z4qgJV9VeZVQY="
   },
   {
     "pname": "HarfBuzzSharp",
@@ -371,8 +371,8 @@
   },
   {
     "pname": "SkFluentAvalonia",
-    "version": "2.1.1",
-    "hash": "sha256-gF4AL5Ru0pbLRn7UTSK7Lr+kDb+z/OgUbDgUrt3XKPk="
+    "version": "2.1.2",
+    "hash": "sha256-3TG3GCMk8VW1/j6DYJO1FVSx1FylXjLDozafxa2bM2A="
   },
   {
     "pname": "SkiaSharp",
diff --git a/pkgs/by-name/sk/skeditor/package.nix b/pkgs/by-name/sk/skeditor/package.nix
index db5b75491f55..bdf4d2eee2e3 100644
--- a/pkgs/by-name/sk/skeditor/package.nix
+++ b/pkgs/by-name/sk/skeditor/package.nix
@@ -9,13 +9,13 @@
 }:
 buildDotnetModule rec {
   pname = "skeditor";
-  version = "2.8.3";
+  version = "2.8.5";
 
   src = fetchFromGitHub {
     owner = "skeditorteam";
     repo = "skeditor";
     rev = "v${version}";
-    hash = "sha256-I/EW/8AkzezYGyPeiRceRVahq+Pfygf1XiJpwwYd9cI=";
+    hash = "sha256-e8mQTkTvR8RfC27VsONqf9UtkM/H8GebxrYVUdJw7PE=";
   };
 
   projectFile = "SkEditor/SkEditor.csproj";
