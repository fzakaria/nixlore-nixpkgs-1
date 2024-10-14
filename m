From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-component-tests.zeroconf: provide aioshelly
Date: Mon, 14 Oct 2024 23:28:10 +0000
Message-ID: <348644.patch.fc8e8e216ebe@nixpkgs.nixlore.dev>
In-Reply-To: <348644@nixpkgs.nixlore.dev>
References: <348644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348644/commits/fc8e8e216ebe30952cb447086e533986ff7a284f
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/tests.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/home-assistant/tests.nix b/pkgs/servers/home-assistant/tests.nix
index e13d75356ae4..07fc9a00b999 100644
--- a/pkgs/servers/home-assistant/tests.nix
+++ b/pkgs/servers/home-assistant/tests.nix
@@ -47,6 +47,9 @@ let
     xiaomi_miio = [
       arrow
     ];
+    zeroconf = [
+      aioshelly
+    ];
     zha = [
       pydeconz
     ];
