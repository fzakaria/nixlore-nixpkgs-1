From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_lib.modules.importApply:_Fix_doc_typo;_`=5Fkey`_?= =?utf-8?q?=E2=86=92_`key`?=
Date: Thu, 08 May 2025 14:45:39 +0000
Message-ID: <405274.patch.1fb144638081@nixpkgs.nixlore.dev>
In-Reply-To: <405274@nixpkgs.nixlore.dev>
References: <405274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405274/commits/1fb1446380810946d746a45e5d936b5bdbca3a46
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `importApply` docs reference using the `_key` attr along with
`importApply` or `_file`, however the actual attr name used by the
module system is `key`.
---
 lib/modules.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 290b9ce0b698..d6061ec6d039 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -1881,7 +1881,7 @@ let
 
     This function does not add support for deduplication and `disabledModules`,
     although that could be achieved by wrapping the returned module and setting
-    the `_key` module attribute.
+    the `key` module attribute.
     The reason for this omission is that the file path is not guaranteed to be
     a unique identifier for the module, as two instances of the module may
     reference different `arg`s in their closures.
