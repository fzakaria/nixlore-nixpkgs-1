From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] edge-runtime: remove comment incorrectly indicating auto-generated
Date: Sat, 04 May 2024 03:05:54 +0000
Message-ID: <308949.patch.97faf3a16d67@nixpkgs.nixlore.dev>
In-Reply-To: <308949@nixpkgs.nixlore.dev>
References: <308949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308949/commits/97faf3a16d67dca8526e78a270429329e8b46528
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I can tell, this is not auto-generated here, and was copied
from `deno/librusty_v8.nix` without also copying its updateScript.
---
 pkgs/development/web/edge-runtime/librusty_v8.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/web/edge-runtime/librusty_v8.nix b/pkgs/development/web/edge-runtime/librusty_v8.nix
index 1e0a306c13b6..1d5e334f2d07 100644
--- a/pkgs/development/web/edge-runtime/librusty_v8.nix
+++ b/pkgs/development/web/edge-runtime/librusty_v8.nix
@@ -1,4 +1,3 @@
-# auto-generated file -- DO NOT EDIT!
 { stdenv, fetchurl }:
 
 let
