From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elastic: 0.1.5 -> 0.1.6
Date: Mon, 16 Dec 2024 09:36:35 +0000
Message-ID: <365545.patch.62fcd4bd81eb@nixpkgs.nixlore.dev>
In-Reply-To: <365545@nixpkgs.nixlore.dev>
References: <365545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365545/commits/62fcd4bd81ebbe59578ee4c6ffc97319e25c9d8d
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/elastic/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/el/elastic/package.nix b/pkgs/by-name/el/elastic/package.nix
index 48596815afa2..fb59c6a86c32 100644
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
