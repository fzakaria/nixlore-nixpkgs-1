From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sunshine: Add comment about autoPatchelfHook's usage
Date: Sat, 30 Mar 2024 18:05:13 +0000
Message-ID: <300287.patch.0df9f80d634b@nixpkgs.nixlore.dev>
In-Reply-To: <300287@nixpkgs.nixlore.dev>
References: <300287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300287/commits/0df9f80d634b09b84de8b919dc82c16c2d7286b7
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sunshine/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/sunshine/default.nix b/pkgs/servers/sunshine/default.nix
index dc0503d8194d..c5cad2a89166 100644
--- a/pkgs/servers/sunshine/default.nix
+++ b/pkgs/servers/sunshine/default.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , fetchFromGitHub
+, autoPatchelfHook
 , autoAddDriverRunpath
 , makeWrapper
 , buildNpmPackage
