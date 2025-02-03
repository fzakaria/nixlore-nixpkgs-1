From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: support ourgroceries component
Date: Mon, 03 Feb 2025 02:33:36 +0000
Message-ID: <379005.patch.92eeaf07cef0@nixpkgs.nixlore.dev>
In-Reply-To: <379005@nixpkgs.nixlore.dev>
References: <379005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379005/commits/92eeaf07cef0a45e1785aca98aa62492fcee9ced
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 6b10ba816b03..3854bdbef08c 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -4103,7 +4103,8 @@
       ];
     "ourgroceries" =
       ps: with ps; [
-      ]; # missing inputs: ourgroceries
+        ourgroceries
+      ];
     "overkiz" =
       ps: with ps; [
         pyoverkiz
@@ -7065,6 +7066,7 @@
     "oralb"
     "otbr"
     "otp"
+    "ourgroceries"
     "overkiz"
     "ovo_energy"
     "owntracks"
