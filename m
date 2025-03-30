From: "Continous" <continous159@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] home-assistant: add decora-wifi
Date: Sun, 30 Mar 2025 09:36:19 +0000
Message-ID: <394560.patch.93cb44e2d2c1@nixpkgs.nixlore.dev>
In-Reply-To: <394560@nixpkgs.nixlore.dev>
References: <394560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394560/commits/93cb44e2d2c1dabac351b8c76fd3a2f01f5066e4
X-GitHub-Login: Continous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index d65575ee75a8..8657939c1955 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -1035,7 +1035,8 @@
       ]; # missing inputs: decora
     "decora_wifi" =
       ps: with ps; [
-      ]; # missing inputs: decora-wifi
+        decora-wifi
+      ];
     "decorquip" =
       ps: with ps; [
       ];
