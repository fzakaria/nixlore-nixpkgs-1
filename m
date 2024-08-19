From: "Martin Eek Gerhardsen" <Martin.Eek.Gerhardsen@sintef.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clamav: 1.3.1 -> 1.4.0
Date: Mon, 19 Aug 2024 12:56:02 +0000
Message-ID: <335806.patch.ae5bd14abe72@nixpkgs.nixlore.dev>
In-Reply-To: <335806@nixpkgs.nixlore.dev>
References: <335806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335806/commits/ae5bd14abe720cc25e626ee42fcd2074843be691
X-GitHub-Login: martiege
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/clamav/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/clamav/default.nix b/pkgs/tools/security/clamav/default.nix
index 4f9ca4fe9e9f..54aab020e7ee 100644
--- a/pkgs/tools/security/clamav/default.nix
+++ b/pkgs/tools/security/clamav/default.nix
@@ -6,11 +6,11 @@
 
 stdenv.mkDerivation rec {
   pname = "clamav";
-  version = "1.3.1";
+  version = "1.4.0";
 
   src = fetchurl {
     url = "https://www.clamav.net/downloads/production/${pname}-${version}.tar.gz";
-    hash = "sha256-EqMDW/JvVfceMQalGl+o17dEVy35imOSCpz/h2p9zOQ=";
+    hash = "sha256-1nqymeXKBdrT2imaXqc9YCCTcqW+zX8TuaM8KQM4pOY=";
   };
 
   patches = [
