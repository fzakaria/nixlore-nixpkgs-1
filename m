From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cfdg: 3.4.1 -> 3.4.2
Date: Tue, 25 Mar 2025 12:42:21 +0000
Message-ID: <393067.patch.d7e1e832c927@nixpkgs.nixlore.dev>
In-Reply-To: <393067@nixpkgs.nixlore.dev>
References: <393067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393067/commits/d7e1e832c9272ade37fbdcccd4b55aa146360a58
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cf/cfdg/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cf/cfdg/package.nix b/pkgs/by-name/cf/cfdg/package.nix
index 77077e01acb9..c6f66b123d13 100644
--- a/pkgs/by-name/cf/cfdg/package.nix
+++ b/pkgs/by-name/cf/cfdg/package.nix
@@ -11,12 +11,12 @@
 
 stdenv.mkDerivation rec {
   pname = "cfdg";
-  version = "3.4.1";
+  version = "3.4.2";
   src = fetchFromGitHub {
     owner = "MtnViewJohn";
     repo = "context-free";
     rev = "Version${version}";
-    sha256 = "sha256-f2VMb0TM50afKf/lGdZBP2z13UrCVgG4/IYi5gnD+ow=";
+    sha256 = "sha256-PtkvhX5PIeN/5UDpAaVwBwfp8ykjsjfH+8iGdbNQOfI=";
   };
 
   nativeBuildInputs = [
