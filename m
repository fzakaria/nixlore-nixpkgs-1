From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/shorewall: Fix typo, chown -> chmod
Date: Thu, 10 Oct 2024 07:06:10 +0000
Message-ID: <347678.patch.9f1d2e97afb3@nixpkgs.nixlore.dev>
In-Reply-To: <347678@nixpkgs.nixlore.dev>
References: <347678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347678/commits/9f1d2e97afb3fd08a4e6ddb8a4833d92923f2d16
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/shorewall.nix  | 2 +-
 nixos/modules/services/networking/shorewall6.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/shorewall.nix b/nixos/modules/services/networking/shorewall.nix
index 05087aaa8b3b..8d05543e9051 100644
--- a/nixos/modules/services/networking/shorewall.nix
+++ b/nixos/modules/services/networking/shorewall.nix
@@ -58,7 +58,7 @@ in {
         install -D -d -m 750 /var/lib/shorewall
         install -D -d -m 755 /var/lock/subsys
         touch                /var/log/shorewall.log
-        chown 750            /var/log/shorewall.log
+        chmod 750            /var/log/shorewall.log
       '';
     };
     environment = {
diff --git a/nixos/modules/services/networking/shorewall6.nix b/nixos/modules/services/networking/shorewall6.nix
index 1eab3284d15f..3088e59fa9eb 100644
--- a/nixos/modules/services/networking/shorewall6.nix
+++ b/nixos/modules/services/networking/shorewall6.nix
@@ -58,7 +58,7 @@ in {
         install -D -d -m 750 /var/lib/shorewall6
         install -D -d -m 755 /var/lock/subsys
         touch                /var/log/shorewall6.log
-        chown 750            /var/log/shorewall6.log
+        chmod 750            /var/log/shorewall6.log
       '';
     };
     environment = {
