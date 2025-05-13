From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bgpq3: 0.1.36.1 -> 0.1.38
Date: Tue, 13 May 2025 13:33:01 +0000
Message-ID: <406749.patch.f4b2a9a60c15@nixpkgs.nixlore.dev>
In-Reply-To: <406749@nixpkgs.nixlore.dev>
References: <406749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406749/commits/f4b2a9a60c15d5d538931d93505ec3fd25b81e44
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bg/bgpq3/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bg/bgpq3/package.nix b/pkgs/by-name/bg/bgpq3/package.nix
index de42af14b940..b8e46187787a 100644
--- a/pkgs/by-name/bg/bgpq3/package.nix
+++ b/pkgs/by-name/bg/bgpq3/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation rec {
   pname = "bgpq3";
-  version = "0.1.36.1";
+  version = "0.1.38";
 
   src = fetchFromGitHub {
     owner = "snar";
     repo = "bgpq3";
     rev = "v${version}";
-    hash = "sha256-rOpggVlXKaf3KBhfZ2lVooDaQA0iRjSbsLXF02GEyBw=";
+    hash = "sha256-rqZI7yqlVHfdRTOsA5V6kzJ2TGCy8mp6yP+rzsQX9Yc=";
   };
 
   meta = with lib; {
