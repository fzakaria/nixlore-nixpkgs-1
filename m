From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] lib/tests/modules/types-attrTag.nix: Clean up unneeded comment
Date: Mon, 10 Jun 2024 10:25:28 +0000
Message-ID: <318756.patch.cc18ecf92f81@nixpkgs.nixlore.dev>
In-Reply-To: <318756@nixpkgs.nixlore.dev>
References: <318756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318756/commits/cc18ecf92f81e276ef3bf4febcb4b1a684661e5a
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/modules/types-attrTag.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/lib/tests/modules/types-attrTag.nix b/lib/tests/modules/types-attrTag.nix
index 7825cfe203fb..277d4cc4cc0b 100644
--- a/lib/tests/modules/types-attrTag.nix
+++ b/lib/tests/modules/types-attrTag.nix
@@ -104,7 +104,6 @@ in
       assert config.merged.positive == { yay = 100; };
       assert config.merged.extensi-foo == { extensible = "foo"; };
       assert config.merged.extensi-bar == { extensible = "bar"; };
-      # assert lib.foldl' (a: b: builtins.trace b a) true (lib.attrNames config.docs);
       assert config.docs."submodules.<name>.foo.bar".type == "signed integer";
       assert config.docs."submodules.<name>.qux".type == "string";
       assert lib.length config.docs."merged.<name>.extensible".declarations == 2;
