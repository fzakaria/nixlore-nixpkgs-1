From: =?utf-8?q?J=C3=B6rg_Thalheim?= <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] ferretdb: buildGo121Module -> buildGoModule
Date: Sat, 27 Jan 2024 22:56:29 +0000
Message-ID: <284355.patch.d6874bb31425@nixpkgs.nixlore.dev>
In-Reply-To: <284355@nixpkgs.nixlore.dev>
References: <284355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284355/commits/d6874bb31425812b73e652339642b4084faefe5f
X-GitHub-Login: devzero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e8130ad55e361930e1d1d349f4f7db10307a5496)
---
 pkgs/servers/nosql/ferretdb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nosql/ferretdb/default.nix b/pkgs/servers/nosql/ferretdb/default.nix
index 0f1e84d0c90c..b1f4584161e7 100644
--- a/pkgs/servers/nosql/ferretdb/default.nix
+++ b/pkgs/servers/nosql/ferretdb/default.nix
@@ -1,10 +1,10 @@
 { lib
-, buildGo121Module
+, buildGoModule
 , fetchFromGitHub
 , nixosTests
 }:
 
-buildGo121Module rec {
+buildGoModule rec {
   pname = "ferretdb";
   version = "1.17.0";
 
