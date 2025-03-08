From: "TheGiraffe3" <TheGiraffe3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] endless-sky: 0.10.10 -> 0.10.12
Date: Sat, 08 Mar 2025 12:04:51 +0000
Message-ID: <388189.patch.639743fdd62e@nixpkgs.nixlore.dev>
In-Reply-To: <388189@nixpkgs.nixlore.dev>
References: <388189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388189/commits/639743fdd62e204b0faf1917434aec79b94bdf98
X-GitHub-Login: TheGiraffe3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Mutsuha Asada <me@momee.mt>
---
 pkgs/by-name/en/endless-sky/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/en/endless-sky/package.nix b/pkgs/by-name/en/endless-sky/package.nix
index 1fe5d05eff48..fd062b868206 100644
--- a/pkgs/by-name/en/endless-sky/package.nix
+++ b/pkgs/by-name/en/endless-sky/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation rec {
   pname = "endless-sky";
-  version = "0.10.10";
+  version = "0.10.12";
 
   src = fetchFromGitHub {
     owner = "endless-sky";
     repo = "endless-sky";
-    rev = "v${version}";
-    sha256 = "sha256-FjQluOFU+fPr4/3WveScRRabDjD/bq8YmXvCU9w9yo8=";
+    tag = "v${version}";
+    hash = "sha256-wulDRzYDteMsL7P18EOl0DiQUMbVaSyVpJ2kWyfAHdY=";
   };
 
   patches = [
