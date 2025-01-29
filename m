From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bluez: do not link to removed test binary
Date: Wed, 29 Jan 2025 22:30:51 +0000
Message-ID: <377833.patch.42a6b7b024d6@nixpkgs.nixlore.dev>
In-Reply-To: <377833@nixpkgs.nixlore.dev>
References: <377833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377833/commits/42a6b7b024d65ed79e8cac762809f01cc2493f56
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/bluez/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/bl/bluez/package.nix b/pkgs/by-name/bl/bluez/package.nix
index dc0ed33f38fb..b3892d9d80aa 100644
--- a/pkgs/by-name/bl/bluez/package.nix
+++ b/pkgs/by-name/bl/bluez/package.nix
@@ -170,7 +170,6 @@ stdenv.mkDerivation (finalAttrs: {
               simple-agent \
               test-adapter \
               test-device \
-              test-thermometer \
               ; do
         ln -s ../test/$t $test/bin/bluez-$t
       done
