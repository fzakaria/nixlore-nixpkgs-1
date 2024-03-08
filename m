From: "~noodlez1232" <contact@nathanielbarragan.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/joycond-cemuhook: fix missing module
Date: Fri, 08 Mar 2024 01:27:29 +0000
Message-ID: <294171.patch.555aad70c0fd@nixpkgs.nixlore.dev>
In-Reply-To: <294171@nixpkgs.nixlore.dev>
References: <294171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294171/commits/555aad70c0fd79520ebd9d15d22bff27439b759f
X-GitHub-Login: Noodlez1232
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that the joycond-cemuhook.nix module was missing from the
module-list.nix. This commit should fix that problem.
---
 nixos/modules/module-list.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 41e369ac1c65..623fe1aead7b 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -203,6 +203,7 @@
   ./programs/i3lock.nix
   ./programs/iotop.nix
   ./programs/java.nix
+  ./programs/joycond-cemuhook.nix
   ./programs/k3b.nix
   ./programs/k40-whisperer.nix
   ./programs/kbdlight.nix
