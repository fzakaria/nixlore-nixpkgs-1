From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uptimed: 0.4.6 -> 0.4.7
Date: Wed, 15 Jan 2025 12:38:35 +0000
Message-ID: <374042.patch.466ee4da6255@nixpkgs.nixlore.dev>
In-Reply-To: <374042@nixpkgs.nixlore.dev>
References: <374042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374042/commits/466ee4da6255a77b822505b983467a1274b1ccb2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/up/uptimed/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/up/uptimed/package.nix b/pkgs/by-name/up/uptimed/package.nix
index af792b1b7936..adfdb5b0e334 100644
--- a/pkgs/by-name/up/uptimed/package.nix
+++ b/pkgs/by-name/up/uptimed/package.nix
@@ -7,10 +7,10 @@
 
 stdenv.mkDerivation rec {
   pname = "uptimed";
-  version = "0.4.6";
+  version = "0.4.7";
 
   src = fetchFromGitHub {
-    sha256 = "sha256-aYP20O/8QotmnpryiFnFAfrpyk5f+0OkbkGxWf2Ug9w=";
+    sha256 = "sha256-gP6Syzu54/co4L+UCPikUhXDpxpfAB4jO/5ZF/9RdN0=";
     rev = "v${version}";
     repo = "uptimed";
     owner = "rpodgorny";
