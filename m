From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/tests/pretix: include zugferd plugin
Date: Mon, 05 Aug 2024 15:25:22 +0000
Message-ID: <332507.patch.a1842b95dbf6@nixpkgs.nixlore.dev>
In-Reply-To: <332507@nixpkgs.nixlore.dev>
References: <332507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332507/commits/a1842b95dbf646b7efc503610070ca953f146515
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Germany from 2025 requires invoice with digital embeds, that are provided
by the zugferd plugin.
---
 nixos/tests/web-apps/pretix.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/web-apps/pretix.nix b/nixos/tests/web-apps/pretix.nix
index 559316f9b85c..ac89a7b3fec3 100644
--- a/nixos/tests/web-apps/pretix.nix
+++ b/nixos/tests/web-apps/pretix.nix
@@ -20,6 +20,7 @@
         plugins = with pkgs.pretix.plugins; [
           passbook
           pages
+          zugferd
         ];
         settings = {
           pretix = {
