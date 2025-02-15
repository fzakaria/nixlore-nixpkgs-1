From: "Artur Manuel" <amad@atl.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xonsh: 0.19.1 -> 0.19.2
Date: Sat, 15 Feb 2025 11:06:40 +0000
Message-ID: <382284.patch.ff12c3a1cfca@nixpkgs.nixlore.dev>
In-Reply-To: <382284@nixpkgs.nixlore.dev>
References: <382284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382284/commits/ff12c3a1cfcaacb4188d282736bbec546112a92f
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xo/xonsh/unwrapped.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xo/xonsh/unwrapped.nix b/pkgs/by-name/xo/xonsh/unwrapped.nix
index 677b2f49b2d2..3125121bf0a7 100644
--- a/pkgs/by-name/xo/xonsh/unwrapped.nix
+++ b/pkgs/by-name/xo/xonsh/unwrapped.nix
@@ -27,7 +27,7 @@
 
 buildPythonPackage rec {
   pname = "xonsh";
-  version = "0.19.1";
+  version = "0.19.2";
   pyproject = true;
 
   # PyPI package ships incomplete tests
@@ -35,7 +35,7 @@ buildPythonPackage rec {
     owner = "xonsh";
     repo = "xonsh";
     tag = version;
-    hash = "sha256-20egNKlJjJO1wdy1anApz0ADBnaHPUSqhfrsPe3QQIs=";
+    hash = "sha256-h5WK/7PZQKHajiaj3BTHLeW4TYhSB/IV0eRZPCSD6qg=";
   };
 
   build-system = [
