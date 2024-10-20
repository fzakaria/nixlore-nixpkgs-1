From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] narsil: 1.3.0-234-g228c4f0cb -> 1.3.0-353-g7a242f456
Date: Sun, 20 Oct 2024 11:10:11 +0000
Message-ID: <349999.patch.20ec8cb38e64@nixpkgs.nixlore.dev>
In-Reply-To: <349999@nixpkgs.nixlore.dev>
References: <349999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349999/commits/20ec8cb38e646bdeda688eb69e2b3bf78126d5fe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/narsil/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/na/narsil/package.nix b/pkgs/by-name/na/narsil/package.nix
index ff46f58ad2a7..93d99d35d8bc 100644
--- a/pkgs/by-name/na/narsil/package.nix
+++ b/pkgs/by-name/na/narsil/package.nix
@@ -14,13 +14,13 @@
 }:
 stdenv.mkDerivation rec {
   pname = "narsil";
-  version = "1.3.0-234-g228c4f0cb";
+  version = "1.3.0-353-g7a242f456";
 
   src = fetchFromGitHub {
     owner = "NickMcConnell";
     repo = "NarSil";
     rev = version;
-    hash = "sha256-82ph8LTtaruaV97gdnqSQI8IfqO9wzYbR7WTGx086pQ=";
+    hash = "sha256-yVhsNdMs1JJH7Wm+Vpeft486LpwVL0rkJmz1KQQECdM=";
   };
 
   passthru.updateScript = nix-update-script { };
