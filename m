From: "Honnip" <me@honnip.page>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] nixosTests.gnome-extensions: `emoji-selector` has been removed
Date: Mon, 03 Jun 2024 13:23:30 +0000
Message-ID: <316910.patch.268c53b55a6a@nixpkgs.nixlore.dev>
In-Reply-To: <316910@nixpkgs.nixlore.dev>
References: <316910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316910/commits/268c53b55a6ab4d6a1d35893e301398395c9236a
X-GitHub-Login: rutrum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d7062ba870086eca86f903774e190ae0aa982ac7)
---
 nixos/tests/gnome-extensions.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/tests/gnome-extensions.nix b/nixos/tests/gnome-extensions.nix
index 51ccabd7e6a6..b2b54e4b13a1 100644
--- a/nixos/tests/gnome-extensions.nix
+++ b/nixos/tests/gnome-extensions.nix
@@ -84,7 +84,6 @@ import ./make-test-python.nix (
       "dash-to-dock"
       "dash-to-panel"
       "ddterm"
-      "emoji-selector"
       "gsconnect"
       "system-monitor-next"
       "desktop-icons-ng-ding"
