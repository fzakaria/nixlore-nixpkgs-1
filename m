From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libtorrent: 0.13.8-unstable-2024-08-20 -> 0.13.8-unstable-2024-08-21
Date: Sat, 31 Aug 2024 23:29:42 +0000
Message-ID: <338693.patch.5a53d141ac60@nixpkgs.nixlore.dev>
In-Reply-To: <338693@nixpkgs.nixlore.dev>
References: <338693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338693/commits/5a53d141ac60a54a7e1dee89a70eb3f1516f41cd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libtorrent/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libtorrent/package.nix b/pkgs/by-name/li/libtorrent/package.nix
index e930d32190ec..8ddf214b2a7f 100644
--- a/pkgs/by-name/li/libtorrent/package.nix
+++ b/pkgs/by-name/li/libtorrent/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation {
   pname = "rakshasa-libtorrent";
-  version = "0.13.8-unstable-2024-08-20";
+  version = "0.13.8-unstable-2024-08-21";
 
   src = fetchFromGitHub {
     owner = "rakshasa";
     repo = "libtorrent";
-    rev = "71a487c66b136524bce5519cb1f9e855621a9101";
-    hash = "sha256-DRdztKBp16aWYfIpGR7KIjSbveqPTx/CVz5KxT73u7k=";
+    rev = "96cb7e53f4b9f1bccf722627b9736fab85424082";
+    hash = "sha256-IxQ9YA6i7FBu92oswIcHk4G6lI+uduUzVzCs9v+b5NI=";
   };
 
   nativeBuildInputs = [
