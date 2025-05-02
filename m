From: "Willy" <jemand771@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/tests/xmpp: fmt
Date: Fri, 02 May 2025 21:07:57 +0000
Message-ID: <403744.patch.0e15667b31e5@nixpkgs.nixlore.dev>
In-Reply-To: <403744@nixpkgs.nixlore.dev>
References: <403744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403744/commits/0e15667b31e5f9de7f5d25a21a96a4fc556edc1c
X-GitHub-Login: jemand771
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/xmpp/xmpp-sendmessage.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/xmpp/xmpp-sendmessage.nix b/nixos/tests/xmpp/xmpp-sendmessage.nix
index 62971d867304..9684fd4a6121 100644
--- a/nixos/tests/xmpp/xmpp-sendmessage.nix
+++ b/nixos/tests/xmpp/xmpp-sendmessage.nix
@@ -15,7 +15,14 @@ let
   '';
 in
 writeScriptBin "send-message" ''
-  #!${(python3.withPackages (ps: [ ps.slixmpp ])).interpreter}
+  #!${
+    (python3.withPackages (
+      ps:
+      [
+        ps.slixmpp
+      ]
+    )).interpreter
+  }
   import logging
   import sys
   import signal
