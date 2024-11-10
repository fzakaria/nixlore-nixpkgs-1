From: "yadokani389" <155296849+yadokani389@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/by-name/li/libskk/package.nix
Date: Sun, 10 Nov 2024 15:25:11 +0000
Message-ID: <355005.patch.383cc6d6234f@nixpkgs.nixlore.dev>
In-Reply-To: <355005@nixpkgs.nixlore.dev>
References: <355005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355005/commits/383cc6d6234f7bd451cf95104155f6bfae9282e6
X-GitHub-Login: yadokani389
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: OTABI Tomoya <tomoya.otabi@gmail.com>
---
 pkgs/by-name/li/libskk/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libskk/package.nix b/pkgs/by-name/li/libskk/package.nix
index c6b806faaede..219a71447e08 100644
--- a/pkgs/by-name/li/libskk/package.nix
+++ b/pkgs/by-name/li/libskk/package.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
     # https://github.com/ueno/libskk/pull/90
     (fetchpatch {
       url = "https://github.com/ueno/libskk/commit/2382ebedc8dca88e745d223ad7badb8b73bbb0de.diff";
-      sha256 = "sha256-e1bKVteNjqmr40XI82Qar63LXPWYIfnUVlo5zQSkPNw=";
+      hash = "sha256-e1bKVteNjqmr40XI82Qar63LXPWYIfnUVlo5zQSkPNw=";
     })
   ];
 
