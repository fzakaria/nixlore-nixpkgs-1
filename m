From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] q2pro: 0-unstable-2025-02-18 -> 0-unstable-2025-03-08
Date: Sun, 09 Mar 2025 17:45:31 +0000
Message-ID: <388481.patch.09e5a69b304f@nixpkgs.nixlore.dev>
In-Reply-To: <388481@nixpkgs.nixlore.dev>
References: <388481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388481/commits/09e5a69b304fe1ca20ed89f4a4a4c3b6670342f3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/q2/q2pro/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/q2/q2pro/package.nix b/pkgs/by-name/q2/q2pro/package.nix
index 54bcbc458d81..72f5706e52ae 100644
--- a/pkgs/by-name/q2/q2pro/package.nix
+++ b/pkgs/by-name/q2/q2pro/package.nix
@@ -30,18 +30,18 @@
 
 stdenv.mkDerivation (finalAttrs: rec {
   pname = "q2pro";
-  version = "0-unstable-2025-02-18";
+  version = "0-unstable-2025-03-08";
 
   src = fetchFromGitHub {
     owner = "skullernet";
     repo = "q2pro";
-    rev = "1b0ee4c04f5509246ae20a3e4a1a19aeacac0d14";
-    hash = "sha256-jJwJXQuyucOo7kS8MiYRiP30aOtTStv2GA+TsYOtouQ=";
+    rev = "700559cd4669c1e2f899a4eae869395c33dd4933";
+    hash = "sha256-zJYEeVPyppVISjKC0L8zfjfoG0c8TjmSAML4gPryT0A=";
   };
 
   # build date and rev number is displayed in the game's console
-  revCount = "3674"; # git rev-list --count ${src.rev}
-  SOURCE_DATE_EPOCH = "1739897801"; # git show -s --format=%ct ${src.rev}
+  revCount = "3697"; # git rev-list --count ${src.rev}
+  SOURCE_DATE_EPOCH = "1741434552"; # git show -s --format=%ct ${src.rev}
 
   nativeBuildInputs =
     [
