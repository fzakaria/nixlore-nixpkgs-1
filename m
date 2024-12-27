From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] caddy: remove unused dependencies
Date: Fri, 27 Dec 2024 22:10:36 +0000
Message-ID: <368657.patch.8aeb92f370f3@nixpkgs.nixlore.dev>
In-Reply-To: <368657@nixpkgs.nixlore.dev>
References: <368657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368657/commits/8aeb92f370f3a14bc2f2a8849b8c5f5775d028a1
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/caddy/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/ca/caddy/package.nix b/pkgs/by-name/ca/caddy/package.nix
index 5a07a76181cf..e0f509b3cd6d 100644
--- a/pkgs/by-name/ca/caddy/package.nix
+++ b/pkgs/by-name/ca/caddy/package.nix
@@ -7,10 +7,6 @@
 , testers
 , installShellFiles
 , stdenv
-, go
-, xcaddy
-, cacert
-, git
 }:
 let
   version = "2.8.4";
