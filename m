From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] roddhjav-apparmor-rules: 0-unstable-2024-08-30 -> 0-unstable-2024-09-08
Date: Sun, 08 Sep 2024 17:32:53 +0000
Message-ID: <340561.patch.edafdd731698@nixpkgs.nixlore.dev>
In-Reply-To: <340561@nixpkgs.nixlore.dev>
References: <340561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340561/commits/edafdd731698f627f15e3fe25bf92d9e560d8ad4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/roddhjav-apparmor-rules/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ro/roddhjav-apparmor-rules/package.nix b/pkgs/by-name/ro/roddhjav-apparmor-rules/package.nix
index 5c856dfa5728..4ddd35d6a701 100644
--- a/pkgs/by-name/ro/roddhjav-apparmor-rules/package.nix
+++ b/pkgs/by-name/ro/roddhjav-apparmor-rules/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "roddhjav-apparmor-rules";
-  version = "0-unstable-2024-08-30";
+  version = "0-unstable-2024-09-08";
 
   src = fetchFromGitHub {
     owner = "roddhjav";
     repo = "apparmor.d";
-    rev = "fb29e8ba74aa9712b5b06c20e935a7f4cd208b8c";
-    hash = "sha256-zv+51x8vxsh3vXRPb1k6hCShYk7GQz6n0MAp7KFQbAw=";
+    rev = "2af1d06f183302037a10f62641b90ee644a65eaf";
+    hash = "sha256-L+Rj10SonsmoT7D1bi4VPMK//rdUEY7yhKX7eejo9+Q=";
   };
 
   dontConfigure = true;
