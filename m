From: =?utf-8?q?J=C3=B6rg_Thalheim?= <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ferretdb: buildGo121Module -> buildGoModule
Date: Tue, 09 Jan 2024 14:46:55 +0000
Message-ID: <279848.patch.117a21e5f6bf@nixpkgs.nixlore.dev>
In-Reply-To: <279848@nixpkgs.nixlore.dev>
References: <279848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279848/commits/117a21e5f6bfb96dae335a11872d704a4022f859
X-GitHub-Login: github-actions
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
 
