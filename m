From: "Kenny Strawn" <kstrawn0@saddleback.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Remove ftpmirror.gnu.org from list of GNU mirrors
Date: Fri, 19 Jul 2024 14:44:41 +0000
Message-ID: <328452.patch.0ac2ed611fd0@nixpkgs.nixlore.dev>
In-Reply-To: <328452@nixpkgs.nixlore.dev>
References: <328452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328452/commits/0ac2ed611fd0259f4ec149147dd448ad44361ffa
X-GitHub-Login: kennystrawnmusic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchurl/mirrors.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/fetchurl/mirrors.nix b/pkgs/build-support/fetchurl/mirrors.nix
index e192c650a4dd..261251e31f2e 100644
--- a/pkgs/build-support/fetchurl/mirrors.nix
+++ b/pkgs/build-support/fetchurl/mirrors.nix
@@ -79,9 +79,9 @@
 
   # GNU (https://www.gnu.org/prep/ftp.html)
   gnu = [
-    # This one redirects to a (supposedly) nearby and (supposedly) up-to-date
-    # mirror
-    "https://ftpmirror.gnu.org/"
+    # This one used to redirect to a (supposedly) nearby
+    # and (supposedly) up-to-date mirror but no longer does
+#     "https://ftpmirror.gnu.org/"
 
     "https://ftp.nluug.nl/pub/gnu/"
     "https://mirrors.kernel.org/gnu/"
