From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests/freetube: fix OCR keyword
Date: Sun, 27 Oct 2024 02:37:36 +0000
Message-ID: <351551.patch.cbaccf94d43f@nixpkgs.nixlore.dev>
In-Reply-To: <351551@nixpkgs.nixlore.dev>
References: <351551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351551/commits/cbaccf94d43fcba498195e8029491e8125a76087
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/freetube.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/freetube.nix b/nixos/tests/freetube.nix
index 4b5b2ed343f1..c886f1ee116e 100644
--- a/nixos/tests/freetube.nix
+++ b/nixos/tests/freetube.nix
@@ -35,7 +35,7 @@ let
         machine.wait_for_text('Your Subscription list is currently empty')
         machine.screenshot("main.png")
         machine.send_key("ctrl-comma")
-        machine.wait_for_text('Data Settings', timeout=60)
+        machine.wait_for_text('Data', timeout=60)
         machine.screenshot("preferences.png")
       '';
     });
