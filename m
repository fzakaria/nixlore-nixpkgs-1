From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] screen-message: 0.28 -> 0.29
Date: Tue, 12 Nov 2024 13:53:33 +0000
Message-ID: <355435.patch.14a09fe48f5b@nixpkgs.nixlore.dev>
In-Reply-To: <355435@nixpkgs.nixlore.dev>
References: <355435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355435/commits/14a09fe48f5bf7d633a79ee6cd2999a9d309825b
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/screen-message/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sc/screen-message/package.nix b/pkgs/by-name/sc/screen-message/package.nix
index c049c3841ea6..c8ad7e050a96 100644
--- a/pkgs/by-name/sc/screen-message/package.nix
+++ b/pkgs/by-name/sc/screen-message/package.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "screen-message";
-  version = "0.28";
+  version = "0.29";
 
   src = fetchFromGitHub {
     owner = "nomeata";
     repo = "screen-message";
     rev = version;
-    hash = "sha256-KHJL1N72Hc1B1m0olxoZxBHIpq/d/T3m2VdS5XC9+tk=";
+    hash = "sha256-fwKle+aXZuiNo5ksrigj7BGLv2fUILN2GluHHZ6co6s=";
   };
 
   nativeBuildInputs = [ autoreconfHook pkg-config ];
