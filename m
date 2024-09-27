From: "ocfox" <i@ocfox.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] x509-limbo: unstable-2024-03-13 -> unstable-2024-09-25
Date: Fri, 27 Sep 2024 04:22:15 +0000
Message-ID: <344793.patch.52aa2abed994@nixpkgs.nixlore.dev>
In-Reply-To: <344793@nixpkgs.nixlore.dev>
References: <344793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344793/commits/52aa2abed994da7201f59639017a69c13a466f24
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/x5/x509-limbo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/x5/x509-limbo/package.nix b/pkgs/by-name/x5/x509-limbo/package.nix
index 0971d8b6cd45..fa6835b5711a 100644
--- a/pkgs/by-name/x5/x509-limbo/package.nix
+++ b/pkgs/by-name/x5/x509-limbo/package.nix
@@ -5,14 +5,14 @@
 
 python3.pkgs.buildPythonPackage {
   pname = "x509-limbo";
-  version = "unstable-2024-03-13";
+  version = "unstable-2024-09-25";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "C2SP";
     repo = "x509-limbo";
-    rev = "a04fb05cf132e1405f71c12616cf0aead829909a";
-    hash = "sha256-TA4ciHkXg/RKzcIs2bwpx7CxsQDyQMG636Rr74xPsBA=";
+    rev = "4d87f8fcb080ca175389dab8fac34ccb3821ad01";
+    hash = "sha256-uPbynIRwpwogVXlZ2j16Ap1zeJfNbc4d8LDxcp2rXHs=";
   };
 
   dependencies = with python3.pkgs; [
