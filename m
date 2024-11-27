From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/22] document a bit
Date: Wed, 27 Nov 2024 20:55:48 +0000
Message-ID: <359668.patch.a78bfe0c43a6@nixpkgs.nixlore.dev>
In-Reply-To: <359668@nixpkgs.nixlore.dev>
References: <359668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359668/commits/a78bfe0c43a64d81009f3193f76e62bc16adebf2
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 0f3e38e941cb..fe3bc0e1b014 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -1264,7 +1264,15 @@ let
       (opt.highestPrio or defaultOverridePriority)
       (f opt.value);
 
-  # Spec is an attrpath spec, extra is an additional argument, depending on the action
+  /**
+
+    # Spec is an attrpath spec, extra is an additional argument, depending on the action
+
+    A modern version of `lib.modules.doRename` that is used using attrpath
+    declarations as defined in `lib.modules.associateWithAttrPath`.
+
+    # Inputs
+  */
   doRename2 = spec: extra:
     let
       attrPaths = lib.attrsets.associateWithAttrPath spec;
