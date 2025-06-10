From: "Airradda" <git@airradda.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] grayjay: 8->9
Date: Tue, 10 Jun 2025 19:59:27 +0000
Message-ID: <415674.patch.21d844a33744@nixpkgs.nixlore.dev>
In-Reply-To: <415674@nixpkgs.nixlore.dev>
References: <415674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415674/commits/21d844a33744c7000d632fc8e5671aa30a26a79c
X-GitHub-Login: Airradda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grayjay/deps.json   | 5 -----
 pkgs/by-name/gr/grayjay/package.nix | 4 ++--
 2 files changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/gr/grayjay/deps.json b/pkgs/by-name/gr/grayjay/deps.json
index 37e2160290d4..111f103ba851 100644
--- a/pkgs/by-name/gr/grayjay/deps.json
+++ b/pkgs/by-name/gr/grayjay/deps.json
@@ -84,11 +84,6 @@
     "version": "7.4.5",
     "hash": "sha256-IvttjtyJXWVhuJNkqqxNpLwM3WtljHuHSaKtSkblAqE="
   },
-  {
-    "pname": "Microsoft.ClearScript.V8.Native.win-x64",
-    "version": "7.4.3",
-    "hash": "sha256-8lRSVozrki7h64MIgP6v0VWEV1fR1op+hjHd8S4nJ88="
-  },
   {
     "pname": "Microsoft.ClearScript.V8.Native.win-x64",
     "version": "7.4.5",
diff --git a/pkgs/by-name/gr/grayjay/package.nix b/pkgs/by-name/gr/grayjay/package.nix
index 7c329a4000b0..b2634e4ed549 100644
--- a/pkgs/by-name/gr/grayjay/package.nix
+++ b/pkgs/by-name/gr/grayjay/package.nix
@@ -35,13 +35,13 @@
   _experimental-update-script-combinators,
 }:
 let
-  version = "8";
+  version = "9";
   src = fetchFromGitLab {
     domain = "gitlab.futo.org";
     owner = "videostreaming";
     repo = "Grayjay.Desktop";
     tag = version;
-    hash = "sha256-inJteBsGrLp09vhhfZnMKmKOot2ElAzDp6TfOlXwsy8=";
+    hash = "sha256-O211trFJ9tQRVdlztp5ER0Ej6SIrCDn45mRGns7NV90=";
     fetchSubmodules = true;
     fetchLFS = true;
   };
