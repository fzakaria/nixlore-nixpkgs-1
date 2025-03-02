From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libvmi: 0.14.0-unstable-2024-11-06 -> 0.14.0-unstable-2025-02-27
Date: Sun, 02 Mar 2025 03:36:49 +0000
Message-ID: <386303.patch.018ae91af69e@nixpkgs.nixlore.dev>
In-Reply-To: <386303@nixpkgs.nixlore.dev>
References: <386303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386303/commits/018ae91af69e5eab8b40243323eec98e38fe993e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libvmi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libvmi/package.nix b/pkgs/by-name/li/libvmi/package.nix
index 33ca483616d6..8a0ed3339a74 100644
--- a/pkgs/by-name/li/libvmi/package.nix
+++ b/pkgs/by-name/li/libvmi/package.nix
@@ -24,14 +24,14 @@
 
 let
   pname = "libvmi";
-  version = "0.14.0-unstable-2024-11-06";
+  version = "0.14.0-unstable-2025-02-27";
   libVersion = "0.0.15";
 
   src = fetchFromGitHub {
     owner = "libvmi";
     repo = "libvmi";
-    rev = "8f9b010b0261dbc11e2dda5e718b0e9507109232";
-    hash = "sha256-CqRv5HgGcCHu1N283NzlkRfFqJlkLUJAz3aMiSXR+0s=";
+    rev = "f02aeb751fd27bd4ae753dcd5904a4ef3232821e";
+    hash = "sha256-h5kevP8B1iKJBZMaEaxkrAIgnUy7yOCnN3G3oYf/eNo=";
   };
 in
 
