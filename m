From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] redis: 7.0.13 -> 7.0.14
Date: Sun, 22 Oct 2023 15:53:34 +0000
Message-ID: <262769.patch.be6d4552a5d6@nixpkgs.nixlore.dev>
In-Reply-To: <262769@nixpkgs.nixlore.dev>
References: <262769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262769/commits/be6d4552a5d6f1d220dcd965dd5a5600179ed52b
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/redis/redis/raw/7.0.14/00-RELEASENOTES
---
 pkgs/servers/nosql/redis/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nosql/redis/default.nix b/pkgs/servers/nosql/redis/default.nix
index dc004ea900f1..c530a60cb828 100644
--- a/pkgs/servers/nosql/redis/default.nix
+++ b/pkgs/servers/nosql/redis/default.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation rec {
   pname = "redis";
-  version = "7.0.13";
+  version = "7.0.14";
 
   src = fetchurl {
     url = "https://download.redis.io/releases/${pname}-${version}.tar.gz";
-    hash = "sha256-lwZXdNX7g4jrDYkTRY3s/LFn01bkDTHdAc0wwcw5FnM=";
+    hash = "sha256-fhzfNH9JcOo51bf9sZrt7EwhlC4gLeZb3reC040vKZ8=";
   };
 
   patches = [
