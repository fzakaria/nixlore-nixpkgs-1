From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] poedit: 3.5.2 -> 3.6.1
Date: Mon, 28 Apr 2025 10:31:38 +0000
Message-ID: <402497.patch.27b42314b66f@nixpkgs.nixlore.dev>
In-Reply-To: <402497@nixpkgs.nixlore.dev>
References: <402497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402497/commits/27b42314b66fcd4a5874a97047906b997096b0ca
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/poedit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/poedit/package.nix b/pkgs/by-name/po/poedit/package.nix
index 09f60abdc6c9..67222226a242 100644
--- a/pkgs/by-name/po/poedit/package.nix
+++ b/pkgs/by-name/po/poedit/package.nix
@@ -24,13 +24,13 @@
 
 stdenv.mkDerivation rec {
   pname = "poedit";
-  version = "3.5.2";
+  version = "3.6.1";
 
   src = fetchFromGitHub {
     owner = "vslavik";
     repo = "poedit";
     rev = "v${version}-oss";
-    hash = "sha256-FYLTHVoqXypW1QhnVmIWMp9u+/8pbdUoV7v9GSWEMIU=";
+    hash = "sha256-R3X1bWcbIJX2a1qf7hNuKNV9rp3TzINmtCaO7bkHze4=";
   };
 
   nativeBuildInputs = [
