From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] lib: copy documentation from manual to types.submodulesWith
Date: Sat, 31 May 2025 20:00:36 +0000
Message-ID: <412746.patch.dce0fe45585a@nixpkgs.nixlore.dev>
In-Reply-To: <412746@nixpkgs.nixlore.dev>
References: <412746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412746/commits/dce0fe45585aa04669811fd5f85f5f2ccec20ea6
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To have https://noogle.dev/f/lib/types/submoduleWith present something.
---
 lib/types.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/lib/types.nix b/lib/types.nix
index 715da842ac01..af8d97c77fa1 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -1167,6 +1167,9 @@ let
             mergedOption.type;
       };
 
+      /**
+        See https://nixos.org/manual/nixos/unstable/#sec-option-types-submodule
+      */
       submoduleWith =
         {
           modules,
