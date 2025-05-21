From: "Liam Murphy" <liampm32@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tinygo: unmark as broken on Darwin
Date: Wed, 21 May 2025 12:24:05 +0000
Message-ID: <409397.patch.62f8fb0c1a32@nixpkgs.nixlore.dev>
In-Reply-To: <409397@nixpkgs.nixlore.dev>
References: <409397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409397/commits/62f8fb0c1a323ce2707b6272d1259d3a76053f93
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 68443d7da6c9458501a52363196814b467744b6a)
---
 pkgs/by-name/ti/tinygo/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ti/tinygo/package.nix b/pkgs/by-name/ti/tinygo/package.nix
index f0c003ab801b..e32871b6a40d 100644
--- a/pkgs/by-name/ti/tinygo/package.nix
+++ b/pkgs/by-name/ti/tinygo/package.nix
@@ -146,7 +146,6 @@ buildGoModule rec {
     homepage = "https://tinygo.org/";
     description = "Go compiler for small places";
     license = licenses.bsd3;
-    broken = stdenv.hostPlatform.isDarwin;
     maintainers = with maintainers; [
       Madouura
       muscaln
