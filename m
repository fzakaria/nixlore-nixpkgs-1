From: =?utf-8?q?L=C3=A9ana_=E6=B1=9F?= <leana.jiang+git@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: fix example consistency on `mapAttrsRecursiveCond`
Date: Sun, 22 Jun 2025 13:29:06 +0000
Message-ID: <418991.patch.a2f1023f57b9@nixpkgs.nixlore.dev>
In-Reply-To: <418991@nixpkgs.nixlore.dev>
References: <418991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418991/commits/a2f1023f57b9ce21b195fbcdcf48fe9d9cda7795
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The example should take a two argument function `f`.
---
 lib/attrsets.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 84ae52454968..8fac72e741c7 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -1163,7 +1163,7 @@ rec {
     ```nix
     mapAttrsRecursiveCond
       (as: !(as ? "type" && as.type == "derivation"))
-      (x: x.name)
+      (path: x: x.name)
       attrs
     ```
     :::
