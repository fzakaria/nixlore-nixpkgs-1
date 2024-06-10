From: "DrakeTDL" <everyone@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] stash: 0.25.1 -> 0.26.1
Date: Mon, 10 Jun 2024 20:58:02 +0000
Message-ID: <318908.patch.dcd357f6c4d6@nixpkgs.nixlore.dev>
In-Reply-To: <318908@nixpkgs.nixlore.dev>
References: <318908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318908/commits/dcd357f6c4d64f2ff528e82f6fd4c76995905023
X-GitHub-Login: DrakeTDL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stash/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/st/stash/package.nix b/pkgs/by-name/st/stash/package.nix
index 46c3df1a33d3..9fe8799df249 100644
--- a/pkgs/by-name/st/stash/package.nix
+++ b/pkgs/by-name/st/stash/package.nix
@@ -5,20 +5,20 @@
 }:
 let
 
-  version = "0.25.1";
+  version = "0.26.1";
 
   sources = {
     x86_64-linux = {
       url = "https://github.com/stashapp/stash/releases/download/v${version}/stash-linux";
-      hash = "sha256-Rb4x6iKx6T9NPuWWDbNaz+35XPzLqZzSm0psv+k2Gw4=";
+      hash = "sha256-Z+Zd3WXMABa8MmpX4xGdHavre5nzYkg5Ok+0b8dM1N4=";
     };
     aarch64-linux = {
       url = "https://github.com/stashapp/stash/releases/download/v${version}/stash-linux-arm64v8";
-      hash = "sha256-6qPyIYKFkhmBNO47w9E91FSKlByepBOnl0MNJighGSc=";
+      hash = "sha256-5e2r/qZXD0nCuw+jPDb9LWGclFWpxHIrJsoLjbBvogg=";
     };
     x86_64-darwin = {
       url = "https://github.com/stashapp/stash/releases/download/v${version}/stash-macos";
-      hash = "sha256-W8+rgqWUDTOB8ykGO2GL9tKEjaDXdx9LpFg0TAtJsxM=";
+      hash = "sha256-jJPsjVLneqmtZduiUjM1nPX7t39cH/UWTXve68EC4Jw=";
     };
   };
 in
