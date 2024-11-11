From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snac2: 2.59 -> 2.62
Date: Mon, 11 Nov 2024 12:27:10 +0000
Message-ID: <355192.patch.b121fa4f62b8@nixpkgs.nixlore.dev>
In-Reply-To: <355192@nixpkgs.nixlore.dev>
References: <355192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355192/commits/b121fa4f62b8e55011c28bd11ded65e5b57edd8b
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://codeberg.org/grunfink/snac2/compare/2.59...2.62

Changelog: https://codeberg.org/grunfink/snac2/src/tag/2.62/RELEASE_NOTES.md
---
 pkgs/servers/snac2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/snac2/default.nix b/pkgs/servers/snac2/default.nix
index 0b8f718d0c96..bd3999e3912c 100644
--- a/pkgs/servers/snac2/default.nix
+++ b/pkgs/servers/snac2/default.nix
@@ -10,14 +10,14 @@
 
 stdenv.mkDerivation rec {
   pname = "snac2";
-  version = "2.59";
+  version = "2.62";
 
   src = fetchFromGitea {
     domain = "codeberg.org";
     owner = "grunfink";
     repo = pname;
     rev = version;
-    hash = "sha256-CIn+/LC6z+2lnU8w3EzrBIBg94J9OnCxME2mZW65OwE=";
+    hash = "sha256-SjNMs8Lb2XbmAzpTV4dGnAdJUBhWFqYTYzNATCe188I=";
   };
 
   buildInputs = [ curl openssl ];
