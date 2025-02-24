From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] q2pro: 0-unstable-2025-02-05 -> 0-unstable-2025-02-18
Date: Mon, 24 Feb 2025 14:02:53 +0000
Message-ID: <384775.patch.dbe01e7d275c@nixpkgs.nixlore.dev>
In-Reply-To: <384775@nixpkgs.nixlore.dev>
References: <384775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384775/commits/dbe01e7d275ced43a3386eed661e07472076efd0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/q2/q2pro/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/q2/q2pro/package.nix b/pkgs/by-name/q2/q2pro/package.nix
index 814414616190..54bcbc458d81 100644
--- a/pkgs/by-name/q2/q2pro/package.nix
+++ b/pkgs/by-name/q2/q2pro/package.nix
@@ -30,18 +30,18 @@
 
 stdenv.mkDerivation (finalAttrs: rec {
   pname = "q2pro";
-  version = "0-unstable-2025-02-05";
+  version = "0-unstable-2025-02-18";
 
   src = fetchFromGitHub {
     owner = "skullernet";
     repo = "q2pro";
-    rev = "6e505b11f570c6f3fcce05959d789cec5da87c2d";
-    hash = "sha256-ioqUCNulUs7oSQVc9ElJu72sY838bEFvAbFZV+2UFRU=";
+    rev = "1b0ee4c04f5509246ae20a3e4a1a19aeacac0d14";
+    hash = "sha256-jJwJXQuyucOo7kS8MiYRiP30aOtTStv2GA+TsYOtouQ=";
   };
 
   # build date and rev number is displayed in the game's console
-  revCount = "3671"; # git rev-list --count ${src.rev}
-  SOURCE_DATE_EPOCH = "1738774402"; # git show -s --format=%ct ${src.rev}
+  revCount = "3674"; # git rev-list --count ${src.rev}
+  SOURCE_DATE_EPOCH = "1739897801"; # git show -s --format=%ct ${src.rev}
 
   nativeBuildInputs =
     [
