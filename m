From: "ymstnt" <21342713+ymstnt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hifile: 0.9.9.25 -> 0.9.10.3
Date: Fri, 09 May 2025 20:20:34 +0000
Message-ID: <405706.patch.ad2624e2eb9e@nixpkgs.nixlore.dev>
In-Reply-To: <405706@nixpkgs.nixlore.dev>
References: <405706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405706/commits/ad2624e2eb9e2dbba912449427fd220f376ee5a3
X-GitHub-Login: ymstnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/hifile/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hi/hifile/package.nix b/pkgs/by-name/hi/hifile/package.nix
index d365d3049346..ff9e3c3cf8c1 100644
--- a/pkgs/by-name/hi/hifile/package.nix
+++ b/pkgs/by-name/hi/hifile/package.nix
@@ -2,8 +2,8 @@
   lib,
   appimageTools,
   fetchurl,
-  version ? "0.9.9.25",
-  hash ? "sha256-yxZIp33lBQZebo9UyqLqtAMM9oRJ23jr0YdIcjwnimY=",
+  version ? "0.9.10.3",
+  hash ? "sha256-xduDagiL/DyUZ1SSx+abBzdTwOYRu/dg0kePAnguJzo=",
 }:
 
 let
