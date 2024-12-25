From: =?utf-8?q?Joshua_Kobsch=C3=A4tzki?= <kobschaetzki@zib.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] netbox_4_1: update django-rq -> django-rq3
Date: Wed, 25 Dec 2024 00:52:37 +0000
Message-ID: <368036.patch.aa10dce2b5fe@nixpkgs.nixlore.dev>
In-Reply-To: <368036@nixpkgs.nixlore.dev>
References: <368036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368036/commits/aa10dce2b5fe36fa7a1fcd82268e6d49d687ffcd
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netbox_4_1/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/netbox_4_1/package.nix b/pkgs/by-name/ne/netbox_4_1/package.nix
index 94013f919b44..7c3c085b5a1c 100644
--- a/pkgs/by-name/ne/netbox_4_1/package.nix
+++ b/pkgs/by-name/ne/netbox_4_1/package.nix
@@ -48,7 +48,7 @@ py.pkgs.buildPythonApplication rec {
         django-pglocks
         django-prometheus
         django-redis
-        django-rq
+        django-rq3
         django-tables2
         django-taggit
         django-timezone-field
