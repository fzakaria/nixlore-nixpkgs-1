From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] nixos/lomiri: Add calendar app
Date: Fri, 20 Dec 2024 22:52:07 +0000
Message-ID: <366949.patch.3be40aa35f45@nixpkgs.nixlore.dev>
In-Reply-To: <366949@nixpkgs.nixlore.dev>
References: <366949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366949/commits/3be40aa35f457fbbb8aefda702e1d925564da2d3
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktop-managers/lomiri.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/desktop-managers/lomiri.nix b/nixos/modules/services/desktop-managers/lomiri.nix
index 638c1ef9bfcc..016b1a95691b 100644
--- a/nixos/modules/services/desktop-managers/lomiri.nix
+++ b/nixos/modules/services/desktop-managers/lomiri.nix
@@ -86,6 +86,7 @@ in
             libusermetrics
             lomiri
             lomiri-calculator-app
+            lomiri-calendar-app
             lomiri-camera-app
             lomiri-clock-app
             lomiri-content-hub
