From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] ox: remove unused argument
Date: Mon, 23 Dec 2024 16:49:25 +0000
Message-ID: <367688.patch.f26fe7fc820b@nixpkgs.nixlore.dev>
In-Reply-To: <367688@nixpkgs.nixlore.dev>
References: <367688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367688/commits/f26fe7fc820b65b82da225a7071c741602f5d574
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Missing task in 96e67743abd9c95ddea96a4be83f151df334808a
---
 pkgs/by-name/ox/ox/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ox/ox/package.nix b/pkgs/by-name/ox/ox/package.nix
index 0e94114f86c2..b54e9f2d0d39 100644
--- a/pkgs/by-name/ox/ox/package.nix
+++ b/pkgs/by-name/ox/ox/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   fetchFromGitHub,
   rustPlatform,
   versionCheckHook,
