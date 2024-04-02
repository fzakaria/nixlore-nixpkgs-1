From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kstars: 3.6.9 -> 3.7.0
Date: Tue, 02 Apr 2024 22:25:31 +0000
Message-ID: <301072.patch.e12331beb507@nixpkgs.nixlore.dev>
In-Reply-To: <301072@nixpkgs.nixlore.dev>
References: <301072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301072/commits/e12331beb5073d8afde974ad60bfd235f03731b7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/astronomy/kstars/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/astronomy/kstars/default.nix b/pkgs/applications/science/astronomy/kstars/default.nix
index 5fcd8d95f194..b503257a52a2 100644
--- a/pkgs/applications/science/astronomy/kstars/default.nix
+++ b/pkgs/applications/science/astronomy/kstars/default.nix
@@ -37,13 +37,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "kstars";
-  version = "3.6.9";
+  version = "3.7.0";
 
   src = fetchFromGitHub {
     owner = "KDE";
     repo = "kstars";
     rev = "stable-${finalAttrs.version}";
-    hash = "sha256-28RRW+ncMiQcBb/lybEKTeV08ZkF3IqLkeTHNW5nhls=";
+    hash = "sha256-Gd/HUpiw4+T35yn8bhlm95iMdXv9Bd/l3E08Rzov7UA=";
   };
 
   nativeBuildInputs = [
