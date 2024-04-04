From: "Dawid" <nazgu1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] airbuddy: 2.7.1 -> 2.7.2
Date: Thu, 04 Apr 2024 05:44:25 +0000
Message-ID: <301443.patch.1d457b815709@nixpkgs.nixlore.dev>
In-Reply-To: <301443@nixpkgs.nixlore.dev>
References: <301443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301443/commits/1d457b815709d42281068f83138f0aca4ce7ea7c
X-GitHub-Login: nazgu1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As there is new version of AirBuddy binary I've updated it.

Remark: download URL returns newest version regardless of the version provided in file name
---
 pkgs/os-specific/darwin/airbuddy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/darwin/airbuddy/default.nix b/pkgs/os-specific/darwin/airbuddy/default.nix
index 19c1ada4408a..e3ce05950f63 100644
--- a/pkgs/os-specific/darwin/airbuddy/default.nix
+++ b/pkgs/os-specific/darwin/airbuddy/default.nix
@@ -6,12 +6,12 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "airbuddy";
-  version = "2.7.1";
+  version = "2.7.2";
 
   src = fetchurl {
     name = "AirBuddy.dmg";
     url = "https://download.airbuddy.app/WebDownload/AirBuddy_v${finalAttrs.version}.dmg";
-    hash = "sha256-z8iy3kIBO+1HDgmWxXmFHArLdw85CLNSMvMFZfEJAp0=";
+    hash = "sha256-bsxVfWthmetF0gfMgsZRAfdNzhplU+NpK+Xtk5NFaeg=";
   };
 
   dontPatch = true;
