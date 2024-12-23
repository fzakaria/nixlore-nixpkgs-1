From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] ox: prefer tag rather than rev for fetchFromGitHub
Date: Mon, 23 Dec 2024 16:49:26 +0000
Message-ID: <367688.patch.2bd5556f6342@nixpkgs.nixlore.dev>
In-Reply-To: <367688@nixpkgs.nixlore.dev>
References: <367688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367688/commits/2bd5556f6342ce217fbecd2eadfb810a33cb5ddb
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introduced in 7822cb3
---
 pkgs/by-name/ox/ox/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ox/ox/package.nix b/pkgs/by-name/ox/ox/package.nix
index b54e9f2d0d39..06b57513a983 100644
--- a/pkgs/by-name/ox/ox/package.nix
+++ b/pkgs/by-name/ox/ox/package.nix
@@ -13,7 +13,7 @@ rustPlatform.buildRustPackage rec {
   src = fetchFromGitHub {
     owner = "curlpipe";
     repo = pname;
-    rev = version;
+    tag = version;
     hash = "sha256-kTCdq3C0OUQS3tQRwEJ0+MTHZ8j2nnUARjdbmfH6ed4=";
   };
 
