From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ryubing: 1.2.81 -> 1.2.82
Date: Sun, 23 Feb 2025 08:58:12 +0000
Message-ID: <384463.patch.cf7a6ca95d8b@nixpkgs.nixlore.dev>
In-Reply-To: <384463@nixpkgs.nixlore.dev>
References: <384463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384463/commits/cf7a6ca95d8bea0ef5cdf069037c0c6bfb5fad09
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ry/ryubing/deps.json   | 24 ++----------------------
 pkgs/by-name/ry/ryubing/package.nix |  4 ++--
 2 files changed, 4 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/ry/ryubing/deps.json b/pkgs/by-name/ry/ryubing/deps.json
index c5db03125e64..fc8d66861af9 100644
--- a/pkgs/by-name/ry/ryubing/deps.json
+++ b/pkgs/by-name/ry/ryubing/deps.json
@@ -1,24 +1,9 @@
 [
-  {
-    "pname": "Avalonia",
-    "version": "11.0.0",
-    "hash": "sha256-7QE0MtD1QDiG3gRx5xW33E33BXyEtASQSw+Wi3Lmy3E="
-  },
-  {
-    "pname": "Avalonia",
-    "version": "11.0.10",
-    "hash": "sha256-FuGl5admJ9AeRNrg/faGfqx8pwxGxdkmbnth9Jxhelc="
-  },
   {
     "pname": "Avalonia",
     "version": "11.0.13",
     "hash": "sha256-D0KHUUC3FxhOxeVowzVHRtRYfoV1G8Xk55LMF4Rw8w4="
   },
-  {
-    "pname": "Avalonia",
-    "version": "11.0.4",
-    "hash": "sha256-YEqAwBRAhvhN5eT8GqOA8XsSwEF4ccwTMBWxBlIHLUo="
-  },
   {
     "pname": "Avalonia.Angle.Windows.Natives",
     "version": "2.1.0.2023020321",
@@ -44,11 +29,6 @@
     "version": "11.0.13",
     "hash": "sha256-Mi6Z55KbQuU7RSiWkMjFzktZxuyuQyXnDw5B1ZS0bHc="
   },
-  {
-    "pname": "Avalonia.Controls.DataGrid",
-    "version": "11.0.4",
-    "hash": "sha256-wlig5frBAO1DPH9GX0h8MZQq3U4F4K16EliC6N0NbII="
-  },
   {
     "pname": "Avalonia.Controls.ItemsRepeater",
     "version": "11.0.4",
@@ -171,8 +151,8 @@
   },
   {
     "pname": "Gommon",
-    "version": "2.7.0.2",
-    "hash": "sha256-gFDtIC6VJ8aaxolppXPG8pBTe9ApBCDy2DFm8Qrxa5w="
+    "version": "2.7.1",
+    "hash": "sha256-tD1gdk4umsl7r5jFd2Wyx3zeRE9BX1FQfZMYoCcpmwY="
   },
   {
     "pname": "HarfBuzzSharp",
diff --git a/pkgs/by-name/ry/ryubing/package.nix b/pkgs/by-name/ry/ryubing/package.nix
index b30d3abfc409..5a9b762224ef 100644
--- a/pkgs/by-name/ry/ryubing/package.nix
+++ b/pkgs/by-name/ry/ryubing/package.nix
@@ -30,13 +30,13 @@
 
 buildDotnetModule rec {
   pname = "ryubing";
-  version = "1.2.81";
+  version = "1.2.82";
 
   src = fetchFromGitHub {
     owner = "Ryubing";
     repo = "Ryujinx";
     rev = version;
-    hash = "sha256-P/lTXhdSXhoseBYC5NcSZDCQCUL9z2yt5LuGj8V0BdU=";
+    hash = "sha256-pLzmfrdjpn2DTg2AJF1yyTJJPxHScQTX+yq9MbuzMHk=";
   };
 
   nativeBuildInputs = lib.optional stdenv.isDarwin [
