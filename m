From: "Matteo Pacini" <m@matteopacini.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] brave: add darwin maintainer
Date: Fri, 01 Nov 2024 14:09:13 +0000
Message-ID: <352880.patch.c00f07313fb0@nixpkgs.nixlore.dev>
In-Reply-To: <352880@nixpkgs.nixlore.dev>
References: <352880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352880/commits/c00f07313fb04e9d2233273fa5067065c5ffd9d1
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/brave/make-brave.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/br/brave/make-brave.nix b/pkgs/by-name/br/brave/make-brave.nix
index 709e5326f5f5..48b1ad51bb10 100644
--- a/pkgs/by-name/br/brave/make-brave.nix
+++ b/pkgs/by-name/br/brave/make-brave.nix
@@ -310,6 +310,7 @@ stdenv.mkDerivation {
       jefflabonte
       nasirhm
       buckley310
+      matteopacini
     ];
     platforms = [
       "aarch64-linux"
