From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] getAttrs: fix argument doc
Date: Fri, 24 Nov 2023 08:05:16 +0000
Message-ID: <269586.patch.dbf7ea821464@nixpkgs.nixlore.dev>
In-Reply-To: <269586@nixpkgs.nixlore.dev>
References: <269586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269586/commits/dbf7ea82146498d4ad4c240a3290a3bee02593c6
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/attrsets.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index de5968b95348..1b43be6507de 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -548,7 +548,7 @@ rec {
 
     `names`
 
-    : A list of attribute names to get out of `set`
+    : A list of attribute names to get out of `attrs`
 
     `attrs`
 
