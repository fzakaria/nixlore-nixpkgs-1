From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/16] home-assistant-component-tests.songpal: provide isal dependency
Date: Sat, 10 Aug 2024 18:21:55 +0000
Message-ID: <333745.patch.b444a2eac059@nixpkgs.nixlore.dev>
In-Reply-To: <333745@nixpkgs.nixlore.dev>
References: <333745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333745/commits/b444a2eac059420d822febd59fbd02b8700515c6
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/tests.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/home-assistant/tests.nix b/pkgs/servers/home-assistant/tests.nix
index 3e493b722802..b0e309a6791d 100644
--- a/pkgs/servers/home-assistant/tests.nix
+++ b/pkgs/servers/home-assistant/tests.nix
@@ -35,6 +35,9 @@ let
     shelly = [
       pyswitchbot
     ];
+    songpal = [
+      isal
+    ];
     tilt_ble = [
       ibeacon-ble
     ];
