From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tdom: 0.9.4 -> 0.9.5
Date: Fri, 18 Oct 2024 03:05:32 +0000
Message-ID: <349442.patch.ca59d9f6edf1@nixpkgs.nixlore.dev>
In-Reply-To: <349442@nixpkgs.nixlore.dev>
References: <349442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349442/commits/ca59d9f6edf15a00a8014b6742ecb11229ff0020
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/td/tdom/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/td/tdom/package.nix b/pkgs/by-name/td/tdom/package.nix
index 3cd36bde2e03..a9b96c8d940a 100644
--- a/pkgs/by-name/td/tdom/package.nix
+++ b/pkgs/by-name/td/tdom/package.nix
@@ -9,11 +9,11 @@
 
 tcl.mkTclDerivation rec {
   pname = "tdom";
-  version = "0.9.4";
+  version = "0.9.5";
 
   src = fetchzip {
     url = "http://tdom.org/downloads/tdom-${version}-src.tgz";
-    hash = "sha256-7RvHzb4ae1HbJGkXCd68B23q/zhEK6ysYOnT6yeTLU8=";
+    hash = "sha256-WjXIVnz+1Z59fQHMHXzQaIRRwfiBHMTBq/p2alGF+Po=";
   };
 
   buildInputs = [
