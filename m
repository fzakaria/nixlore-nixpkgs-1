From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ttfb: 1.7.0 -> 1.9.0
Date: Sun, 24 Dec 2023 15:16:10 +0000
Message-ID: <276489.patch.fd8c3c0f7a47@nixpkgs.nixlore.dev>
In-Reply-To: <276489@nixpkgs.nixlore.dev>
References: <276489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276489/commits/fd8c3c0f7a476b6c592be4861e55c0f353d96a2a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ttfb/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/ttfb/default.nix b/pkgs/development/tools/ttfb/default.nix
index 550a8f1a8762..ff5e8353481e 100644
--- a/pkgs/development/tools/ttfb/default.nix
+++ b/pkgs/development/tools/ttfb/default.nix
@@ -9,14 +9,14 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "ttfb";
-  version = "1.7.0";
+  version = "1.9.0";
 
   src = fetchCrate {
     inherit pname version;
-    hash = "sha256-GxjG8pyE2rY0h1dpAo+HRUbP31I5Pm4h1fAb6R7V+qU=";
+    hash = "sha256-Gc7F1JEQfuzA/RnorJ9XbyYuEadVXHV9kV4asWpDUUU=";
   };
 
-  cargoHash = "sha256-YdbVtVKt0bKb1R5IQxf9J/0ZA3ZHH+oZ8ryX6f4cGsY=";
+  cargoHash = "sha256-lAksySV2vAW6m4Kaq/2atAjN1e5Li5Rz0C4u+gwz3Ic=";
 
   # The bin feature activates all dependencies of the binary. Otherwise,
   # only the library is build.
