From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] hiddify-app: 2.5.7-unstable-2024-11-18 -> 2.5.7-unstable-2025-01-06
Date: Tue, 31 Dec 2024 18:37:02 +0000
Message-ID: <369740.patch.9bae94fb337c@nixpkgs.nixlore.dev>
In-Reply-To: <369740@nixpkgs.nixlore.dev>
References: <369740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369740/commits/9bae94fb337cf49163df366d84680a616e251bbd
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/hiddify-app/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hi/hiddify-app/package.nix b/pkgs/by-name/hi/hiddify-app/package.nix
index d948f3483e70..bbcc1c6c305c 100644
--- a/pkgs/by-name/hi/hiddify-app/package.nix
+++ b/pkgs/by-name/hi/hiddify-app/package.nix
@@ -12,12 +12,12 @@
 }:
 let
   pname = "hiddify-app";
-  version = "2.5.7-unstable-2024-11-18";
+  version = "2.5.7-unstable-2025-01-06";
   src = fetchFromGitHub {
     owner = "hiddify";
     repo = "hiddify-app";
-    rev = "9d3de0ae2ea2687f189f75fa2a9196a035a0bb32";
-    hash = "sha256-P04A14lFfgvl0kkxMsNXNaHnwfJ3AWkhrfI7VMESGHc=";
+    rev = "e5a1e1d6661039afcdef68406f978f3b6ef56412";
+    hash = "sha256-OFT5sVFiE/8HytFis/s8FyM3lgKOAWj77zvhHkMaikk=";
     fetchSubmodules = true;
   };
   libcore = buildGoModule rec {
