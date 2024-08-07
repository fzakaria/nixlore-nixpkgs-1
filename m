From: "souxd" <51197853+souxd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update zt-bcc.nix
Date: Wed, 07 Aug 2024 09:02:23 +0000
Message-ID: <332951.patch.10d795e7fd0b@nixpkgs.nixlore.dev>
In-Reply-To: <332951@nixpkgs.nixlore.dev>
References: <332951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332951/commits/10d795e7fd0bbe1d2bb673105c9f42339da002b8
X-GitHub-Login: souxd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

removed unnecessary "pkg-config"
---
 pkgs/games/doom-ports/zdoom/zt-bcc.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/games/doom-ports/zdoom/zt-bcc.nix b/pkgs/games/doom-ports/zdoom/zt-bcc.nix
index 64452eb5ad2e..f64b7c21db1e 100644
--- a/pkgs/games/doom-ports/zdoom/zt-bcc.nix
+++ b/pkgs/games/doom-ports/zdoom/zt-bcc.nix
@@ -1,7 +1,6 @@
 { lib
 , stdenv
 , fetchFromGitHub
-, pkg-config
 }:
 
 stdenv.mkDerivation rec {
