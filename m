From: "Honnip" <me@honnip.page>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixosTests.gnome-extensions: `emoji-selector` has been removed
Date: Mon, 27 May 2024 09:34:40 +0000
Message-ID: <315046.patch.d7062ba87008@nixpkgs.nixlore.dev>
In-Reply-To: <315046@nixpkgs.nixlore.dev>
References: <315046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315046/commits/d7062ba870086eca86f903774e190ae0aa982ac7
X-GitHub-Login: honnip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
