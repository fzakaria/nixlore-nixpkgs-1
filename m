From: "AveryanAlex" <alex@averyan.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] cassette: enable strictDeps
Date: Wed, 10 Jul 2024 23:31:03 +0000
Message-ID: <326213.patch.c917ea43eb2b@nixpkgs.nixlore.dev>
In-Reply-To: <326213@nixpkgs.nixlore.dev>
References: <326213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326213/commits/c917ea43eb2bf119958fca67644af514638d1a74
X-GitHub-Login: AveryanAlex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cassette/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ca/cassette/package.nix b/pkgs/by-name/ca/cassette/package.nix
index d434dec4c626..7bdd756f59ab 100644
--- a/pkgs/by-name/ca/cassette/package.nix
+++ b/pkgs/by-name/ca/cassette/package.nix
@@ -57,6 +57,8 @@ stdenv.mkDerivation rec {
     webkitgtk_6_0
   ];
 
+  strictDeps = true;
+
   meta = {
     description = "GTK4/Adwaita application that allows you to use Yandex Music service on Linux operating systems";
     homepage = "https://github.com/Rirusha/Cassette";
