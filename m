From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libplist: 2.6.0 -> 2.7.0
Date: Wed, 14 May 2025 19:33:10 +0000
Message-ID: <407138.patch.2fc7ee32edbd@nixpkgs.nixlore.dev>
In-Reply-To: <407138@nixpkgs.nixlore.dev>
References: <407138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407138/commits/2fc7ee32edbd78fbaf2a96ad39cbc27d92105834
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libplist/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libplist/package.nix b/pkgs/by-name/li/libplist/package.nix
index ad66cd6baebe..f85a8ac73398 100644
--- a/pkgs/by-name/li/libplist/package.nix
+++ b/pkgs/by-name/li/libplist/package.nix
@@ -11,7 +11,7 @@
 
 stdenv.mkDerivation rec {
   pname = "libplist";
-  version = "2.6.0";
+  version = "2.7.0";
 
   outputs = [
     "bin"
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
     owner = "libimobiledevice";
     repo = "libplist";
     rev = version;
-    hash = "sha256-hitRcOjbF+L9Og9/qajqFqOhKfRn9+iWLoCKmS9dT80=";
+    hash = "sha256-Rc1KwJR+Pb2lN8019q5ywERrR7WA2LuLRiEvNsZSxXc=";
   };
 
   nativeBuildInputs = [
