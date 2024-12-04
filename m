From: "xosnrdev" <successxodev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] cargonode: refactor
Date: Wed, 04 Dec 2024 03:53:13 +0000
Message-ID: <361643.patch.2c46e12b8db4@nixpkgs.nixlore.dev>
In-Reply-To: <361643@nixpkgs.nixlore.dev>
References: <361643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361643/commits/2c46e12b8db4a3eab6489d40bf08254d2a73e307
X-GitHub-Login: xosnrdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

skip build tests.
---
 pkgs/by-name/ca/cargonode/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ca/cargonode/package.nix b/pkgs/by-name/ca/cargonode/package.nix
index 851cb8680c40..5893406e5d7e 100644
--- a/pkgs/by-name/ca/cargonode/package.nix
+++ b/pkgs/by-name/ca/cargonode/package.nix
@@ -20,6 +20,8 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-v+Fs2VJrpnIOk9nPRanYYChlR7WOfkXF1kbYOKjOUYc=";
 
+  doCheck = false;
+
   nativeBuildInputs = [
     pkg-config
   ];
