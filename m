From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nginxModules.zstd: 0.1.1 -> 2024-04-22
Date: Thu, 13 Feb 2025 08:11:57 +0000
Message-ID: <381674.patch.60d2d7ed0cf6@nixpkgs.nixlore.dev>
In-Reply-To: <381674@nixpkgs.nixlore.dev>
References: <381674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381674/commits/60d2d7ed0cf6a7fd451a2a55f62642f2a703f038
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes ordering issue that breaks SSI.

(cherry picked from commit b2415c564541f15cb577727fb0be66216fb4121c)
---
 pkgs/servers/http/nginx/modules.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/nginx/modules.nix b/pkgs/servers/http/nginx/modules.nix
index 1152a7eb8ac3..c07d1628e939 100644
--- a/pkgs/servers/http/nginx/modules.nix
+++ b/pkgs/servers/http/nginx/modules.nix
@@ -1025,8 +1025,8 @@ let self = {
       name = "zstd";
       owner = "tokers";
       repo = "zstd-nginx-module";
-      rev = "0.1.1";
-      hash = "sha256-1gCV7uUsuYnZfb9e8VfjWkUloVINOUH5qzeJ03kIHgs=";
+      rev = "f4ba115e0b0eaecde545e5f37db6aa18917d8f4b";
+      hash = "sha256-N8D3KRpd79O8sdlPngtK9Ii7XT2imS4F+nkqsHMHw/w=";
     };
 
     inputs = [ zstd ];
