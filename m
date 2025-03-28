From: "Mihai Fufezan" <mihai@fufexan.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprland: 0.48.0 -> 0.48.1
Date: Fri, 28 Mar 2025 16:31:49 +0000
Message-ID: <394044.patch.33b831410e84@nixpkgs.nixlore.dev>
In-Reply-To: <394044@nixpkgs.nixlore.dev>
References: <394044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394044/commits/33b831410e84270d40442cd5eb80f3a092810a6f
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprland/info.json   | 10 +++++-----
 pkgs/by-name/hy/hyprland/package.nix |  4 ++--
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/hy/hyprland/info.json b/pkgs/by-name/hy/hyprland/info.json
index f01f9233f05e..ad4f188f971b 100644
--- a/pkgs/by-name/hy/hyprland/info.json
+++ b/pkgs/by-name/hy/hyprland/info.json
@@ -1,7 +1,7 @@
 {
-  "branch": "main",
-  "commit_hash": "5ee35f914f921e5696030698e74fb5566a804768",
-  "commit_message": "version: bump to 0.48.0",
-  "date": "2025-03-23",
-  "tag": "v0.48.0"
+  "branch": "v0.48.1-b",
+  "commit_hash": "29e2e59fdbab8ed2cc23a20e3c6043d5decb5cdc",
+  "commit_message": "version: bump to v0.48.1",
+  "date": "2025-03-28",
+  "tag": "v0.48.1"
 }
diff --git a/pkgs/by-name/hy/hyprland/package.nix b/pkgs/by-name/hy/hyprland/package.nix
index 59b7302af842..e2714aa085d7 100644
--- a/pkgs/by-name/hy/hyprland/package.nix
+++ b/pkgs/by-name/hy/hyprland/package.nix
@@ -86,14 +86,14 @@ assert assertMsg (!hidpiXWayland)
 
 customStdenv.mkDerivation (finalAttrs: {
   pname = "hyprland" + optionalString debug "-debug";
-  version = "0.48.0";
+  version = "0.48.1";
 
   src = fetchFromGitHub {
     owner = "hyprwm";
     repo = "hyprland";
     fetchSubmodules = true;
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QfXnNrQSa9xDrlzl/dJvsFgMmPECveyU/7cKJ2YyIzI=";
+    hash = "sha256-skuJFly6LSFfyAVy2ByNolkEwIijsTu2TxzQ9ugWarI=";
   };
 
   postPatch = ''
