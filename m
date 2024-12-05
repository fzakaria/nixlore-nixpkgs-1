From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elastic: 0.1.5 -> 0.1.6
Date: Thu, 05 Dec 2024 17:41:38 +0000
Message-ID: <362134.patch.d71e2a76eb1b@nixpkgs.nixlore.dev>
In-Reply-To: <362134@nixpkgs.nixlore.dev>
References: <362134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362134/commits/d71e2a76eb1bdad18f627cc27f5baad49edf6582
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/elastic/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/el/elastic/package.nix b/pkgs/by-name/el/elastic/package.nix
index d9d7681b36c8..02a7e1517716 100644
--- a/pkgs/by-name/el/elastic/package.nix
+++ b/pkgs/by-name/el/elastic/package.nix
@@ -17,14 +17,14 @@
 
 stdenv.mkDerivation rec {
   pname = "elastic";
-  version = "0.1.5";
+  version = "0.1.6";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
     owner = "World";
     repo = "elastic";
     rev = version;
-    hash = "sha256-y/XBXN5RIqnFmxnmkThBGW0B5owgy/1Q/6jmkBCi+rk=";
+    hash = "sha256-D7DqSBP0E0CzjTROh97JXhB8N8q0I2pDo4HbAK8vQ/Y=";
   };
 
   nativeBuildInputs = [
