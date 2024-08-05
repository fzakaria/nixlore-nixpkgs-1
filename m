From: "Martin Zacho" <hi@martinzacho.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add mzacho
Date: Mon, 05 Aug 2024 23:02:04 +0000
Message-ID: <332593.patch.45b7c17ba58f@nixpkgs.nixlore.dev>
In-Reply-To: <332593@nixpkgs.nixlore.dev>
References: <332593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332593/commits/45b7c17ba58f9e656c1dfa3dcc182a2c37043d6e
X-GitHub-Login: mzacho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                   | 6 ++++++
 nixos/modules/services/mail/protonmail-bridge.nix | 1 +
 2 files changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index d034aa8c725c..7e04146ac0f5 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14145,6 +14145,12 @@
     githubId = 9636071;
     name = "Myrl Hex";
   };
+  mzacho = {
+    email = "nixpkgs@martinzacho.net";
+    github = "mzacho";
+    githubId = 16916972;
+    name = "Martin Zacho";
+  };
   n00b0ss = {
     email = "nixpkgs@n00b0ss.de";
     github = "n00b0ss";
diff --git a/nixos/modules/services/mail/protonmail-bridge.nix b/nixos/modules/services/mail/protonmail-bridge.nix
index c46d5ffe14a6..da58d9731f04 100644
--- a/nixos/modules/services/mail/protonmail-bridge.nix
+++ b/nixos/modules/services/mail/protonmail-bridge.nix
@@ -56,4 +56,5 @@ in
     };
     environment.systemPackages = [ cfg.package ];
   };
+  meta.maintainers = with lib.maintainers; [ mzacho ];
 }
