From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] edir: 2.28 -> 2.29
Date: Sun, 28 Apr 2024 03:25:30 +0000
Message-ID: <307387.patch.3f45cbbc060b@nixpkgs.nixlore.dev>
In-Reply-To: <307387@nixpkgs.nixlore.dev>
References: <307387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307387/commits/3f45cbbc060b7a0552f829d29d89871d1a30a2b7
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/edir/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ed/edir/package.nix b/pkgs/by-name/ed/edir/package.nix
index 6eb25a7292bd..cee19b2086dd 100644
--- a/pkgs/by-name/ed/edir/package.nix
+++ b/pkgs/by-name/ed/edir/package.nix
@@ -8,11 +8,11 @@ let
   python3Packages = python3.pkgs;
   attrset = {
     pname = "edir";
-    version = "2.28";
+    version = "2.29";
 
     src = fetchPypi {
       inherit (attrset) pname version;
-      hash = "sha256-tQomMXmqOFHxxWjs1fOzh61JIs7TI6MIXK3Y6Cs/MZA=";
+      hash = "sha256-5b86/M8xqzwWMCRtsH1qwmooyfOhORgXgctRjzQEmlU=";
     };
 
     nativeBuildInputs = with python3Packages; [
