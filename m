From: =?utf-8?q?Markus_L=C3=A4ll?= <markus.l2ll@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] Update pkgs/by-name/si/simplex-chat/package.nix
Date: Sun, 10 Dec 2023 01:04:51 +0000
Message-ID: <273238.patch.5b40f520dc09@nixpkgs.nixlore.dev>
In-Reply-To: <273238@nixpkgs.nixlore.dev>
References: <273238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273238/commits/5b40f520dc097a49da46b7fea06ad1c2420eb584
X-GitHub-Login: eyeinsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: nix-julia <149073815+nix-julia@users.noreply.github.com>
---
 pkgs/by-name/si/simplex-chat/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/si/simplex-chat/package.nix b/pkgs/by-name/si/simplex-chat/package.nix
index 52e92f28e260..edd08eab25e2 100644
--- a/pkgs/by-name/si/simplex-chat/package.nix
+++ b/pkgs/by-name/si/simplex-chat/package.nix
@@ -27,7 +27,7 @@ let
   git_aeson = simplexGit "aeson"
     "aab7b5a14d6c5ea64c64dcaee418de1bb00dcc2b"
     "sha256-OTuJENv5I+9bWy6crllDm1lhkncmye33SCiqh1Sb50s=";
-  git_http2 = pkgs.fetchFromGitHub {
+  git_http2 = fetchFromGitHub {
     owner = "kazu-yamamoto";
     repo = "http2";
     rev = "f5525b755ff2418e6e6ecc69e877363b0d0bcaeb";
