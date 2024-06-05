From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests/lomiri: Fix sound indicator subtest name
Date: Wed, 05 Jun 2024 10:53:54 +0000
Message-ID: <317416.patch.6bbffa915f6e@nixpkgs.nixlore.dev>
In-Reply-To: <317416@nixpkgs.nixlore.dev>
References: <317416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317416/commits/6bbffa915f6e927d9057703cf4aaf12e02cd1e57
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's an ayatana one, not a lomiri one.

(cherry picked from commit 01152519d6cde79a4077d0cf98cf80e2acf8ebdc)
---
 nixos/tests/lomiri.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/lomiri.nix b/nixos/tests/lomiri.nix
index 6ae1e1c666d9..99f04a303be3 100644
--- a/nixos/tests/lomiri.nix
+++ b/nixos/tests/lomiri.nix
@@ -312,7 +312,7 @@ in {
             machine.wait_for_text(r"(Flight|Wi-Fi)")
             machine.screenshot("indicators_network")
 
-        with subtest("lomiri indicator sound works"):
+        with subtest("ayatana indicator sound works"):
             machine.send_key("right")
             machine.wait_for_text(r"(Silent|Volume)")
             machine.screenshot("indicators_sound")
