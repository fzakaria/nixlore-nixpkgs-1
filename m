From: "Adam Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] openvswitch: 3.1.1 -> 3.1.4
Date: Fri, 09 Feb 2024 04:39:13 +0000
Message-ID: <287368.patch.e18bd6dbbf82@nixpkgs.nixlore.dev>
In-Reply-To: <287368@nixpkgs.nixlore.dev>
References: <287368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287368/commits/e18bd6dbbf82a3c57ba0da80aed0327a5448c959
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.openvswitch.org/releases/NEWS-3.1.4.txt
https://mail.openvswitch.org/pipermail/ovs-announce/2024-February/000340.html
https://mail.openvswitch.org/pipermail/ovs-announce/2024-February/000339.html
---
 pkgs/os-specific/linux/openvswitch/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/openvswitch/default.nix b/pkgs/os-specific/linux/openvswitch/default.nix
index 664adfdc164c..b8ce303364a2 100644
--- a/pkgs/os-specific/linux/openvswitch/default.nix
+++ b/pkgs/os-specific/linux/openvswitch/default.nix
@@ -1,4 +1,4 @@
 import ./generic.nix {
-  version = "3.1.1";
-  hash = "sha256-YEiRg6RNO5WlUiQHIhfF9tN6oRvhKnV2JRDO25Ok4gQ=";
+  version = "3.1.4";
+  hash = "sha256-jcqr88fLll9+rTS7kTHYZt/XV0YSD8dTZUntYbG3/go=";
 }
