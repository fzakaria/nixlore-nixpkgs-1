From: "l1npengtul" <l1npengtul@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] remove rec
Date: Tue, 07 Jan 2025 12:07:04 +0000
Message-ID: <371766.patch.0dbba8f67c30@nixpkgs.nixlore.dev>
In-Reply-To: <371766@nixpkgs.nixlore.dev>
References: <371766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371766/commits/0dbba8f67c30ae9d648059dd7cd5019bfecb0a5f
X-GitHub-Login: l1npengfih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ox/oxefmsynth/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ox/oxefmsynth/package.nix b/pkgs/by-name/ox/oxefmsynth/package.nix
index 850f6c7c8492..0a71db1d93c1 100644
--- a/pkgs/by-name/ox/oxefmsynth/package.nix
+++ b/pkgs/by-name/ox/oxefmsynth/package.nix
@@ -19,7 +19,7 @@ let
   };
   version = "1.3.5";
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "oxefmsynth";
   inherit version;
 
