From: "Adam Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openvswitch: 3.3.0 -> 3.3.1
Date: Sun, 07 Jul 2024 13:02:29 +0000
Message-ID: <325259.patch.4b0e74e322f8@nixpkgs.nixlore.dev>
In-Reply-To: <325259@nixpkgs.nixlore.dev>
References: <325259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325259/commits/4b0e74e322f8bb8a69a4378102e00293fbd2bb74
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openvswitch/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openvswitch/package.nix b/pkgs/by-name/op/openvswitch/package.nix
index 0ea5b6391605..3d40039aec6e 100644
--- a/pkgs/by-name/op/openvswitch/package.nix
+++ b/pkgs/by-name/op/openvswitch/package.nix
@@ -1,4 +1,4 @@
 import ./generic.nix {
-  version = "3.3.0";
-  hash = "sha256-Gvy4H7lHwL6IWGaZXWwIjmHfQ1YRFXiSBqKzP3vBsF8=";
+  version = "3.3.1";
+  hash = "sha256-pfKf4OeyVh++G0WdQt297CBNrVPFuak2RXsrczgkEoI=";
 }
