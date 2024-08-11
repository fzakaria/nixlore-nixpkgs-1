From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] home-assistant: support islamic_prayer_times component
Date: Sun, 11 Aug 2024 17:54:35 +0000
Message-ID: <333957.patch.eb55c762c1f4@nixpkgs.nixlore.dev>
In-Reply-To: <333957@nixpkgs.nixlore.dev>
References: <333957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333957/commits/eb55c762c1f4c37ef14becde49e3e312e099fd88
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 67cca39575c5..2d543219a367 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -1993,7 +1993,8 @@
       isal
     ];
     "islamic_prayer_times" = ps: with ps; [
-    ]; # missing inputs: prayer-times-calculator-offline
+      prayer-times-calculator-offline
+    ];
     "ismartwindow" = ps: with ps; [
     ];
     "israel_rail" = ps: with ps; [
@@ -5185,6 +5186,7 @@
     "iqvia"
     "iron_os"
     "isal"
+    "islamic_prayer_times"
     "israel_rail"
     "ista_ecotrend"
     "isy994"
